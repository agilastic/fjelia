import AVFoundation
import CoreImage
import CoreMotion
import Flutter
import UIKit
import simd

/// Prototype: the treadmill belt's speed from the iPhone's LiDAR camera.
/// The LiDAR depth gives the belt's plane and so the metric scale and the
/// feet above it; the video gives the belt's movement, by phase correlation
/// of a straightened 40 × 40 cm patch from frame to frame; the flashlight
/// lights the belt so that its grain shows at a short exposure. Nothing is sent
/// anywhere and no image is stored; a measurement log (numbers only) can be
/// written to the app's documents for analysis.
enum BeltSpeedChannel {
  /// The camera measuring during a recording, without a screen of its own.
  private static var recording: BeltSpeedCamera?
  private static let readings = BeltSpeedReadings()

  static func register(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "fjelia/belt_speed", binaryMessenger: messenger)
    FlutterEventChannel(name: "fjelia/belt_speed/readings", binaryMessenger: messenger)
      .setStreamHandler(readings)
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "available":
        result(BeltSpeedCamera.device() != nil)
      case "start":
        // Measures for a recording: the patch where it was placed last.
        AVCaptureDevice.requestAccess(for: .video) { granted in
          DispatchQueue.main.async {
            guard granted, BeltSpeedCamera.device() != nil else {
              result(FlutterError(code: "camera", message: "No camera access or no LiDAR.", details: nil))
              return
            }
            recording?.stop()
            let camera = BeltSpeedCamera()
            camera.onStatus = { readings.send($0) }
            recording = camera
            UIApplication.shared.isIdleTimerDisabled = true
            camera.start()
            result(nil)
          }
        }
      case "stop":
        recording?.stop()
        recording = nil
        UIApplication.shared.isIdleTimerDisabled = false
        result(nil)
      case "open", "setup":
        AVCaptureDevice.requestAccess(for: .video) { granted in
          DispatchQueue.main.async {
            guard granted else {
              result(FlutterError(code: "camera_permission", message: "Allow camera access.", details: nil))
              return
            }
            guard BeltSpeedCamera.device() != nil else {
              result(FlutterError(code: "unavailable", message: "No LiDAR camera.", details: nil))
              return
            }
            let controller = BeltSpeedViewController()
            controller.modalPresentationStyle = .fullScreen
            topController()?.present(controller, animated: true)
            result(nil)
          }
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  fileprivate static var isRecording: Bool { recording != nil }

  private static func topController() -> UIViewController? {
    let window = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
      .first { $0.isKeyWindow }
    var top = window?.rootViewController
    while let presented = top?.presentedViewController { top = presented }
    return top
  }
}

/// Sends each reading to the app: speed (m/s, or none), whether it is held,
/// the state, the confidence and the distance.
final class BeltSpeedReadings: NSObject, FlutterStreamHandler {
  private var sink: FlutterEventSink?

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    sink = events
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    sink = nil
    return nil
  }

  /// Also when nothing is measured yet: what the camera sees, for the log.
  func send(_ status: BeltSpeedCamera.Status) {
    guard let sink else { return }
    let r = status.reading
    sink([
      "speed": r?.speed as Any? ?? NSNull(),
      "held": r?.held ?? false,
      "state": r?.state.rawValue ?? (status.corners.isEmpty ? "initializing" : "calibrating"),
      "confidence": r?.confidence ?? 0,
      "distance": r?.distance ?? 0,
      "fps": status.fps,
      "belt": status.distanceToBelt as Any? ?? NSNull(),
      "patch": !status.corners.isEmpty,
      "prominence": status.prominence,
      "covered": status.occluded,
      "light": status.torchOn,
      "error": status.error as Any? ?? NSNull(),
    ])
  }
}

/// The LiDAR camera, its depth and video, and the processing of each frame.
final class BeltSpeedCamera: NSObject, AVCaptureVideoDataOutputSampleBufferDelegate,
  AVCaptureDepthDataOutputDelegate
{
  static func device() -> AVCaptureDevice? {
    AVCaptureDevice.default(.builtInLiDARDepthCamera, for: .video, position: .back)
  }

  struct Status {
    var reading: BeltSpeedEstimator.Reading?
    var corners: [CGPoint] = []  // the patch, normalised to the video (0…1)
    var fps = 0.0
    var prominence = 0.0
    var occluded = 0.0
    var rotation = 0.0
    var distanceToBelt: Double?
    var exposure = ""
    /// The flashlight as it really is: on, allowed by iOS (not too warm),
    /// and how often it had to be switched on again.
    var torchOn = false
    var torchAllowed = true
    var torchRestarts = 0
    /// The camera session's last error or interruption, for the log.
    var error: String?
  }

  /// Side of the straightened patch in pixels, and of the patch in metres:
  /// 1.6 mm a pixel, fine enough for the grain of a plain belt.
  static let side = 256
  static let patchSize = 0.40

  let session = AVCaptureSession()
  var onStatus: ((Status) -> Void)?
  let estimator = BeltSpeedEstimator()

  private let sessionQueue = DispatchQueue(label: "belt.session")
  private let dataQueue = DispatchQueue(label: "belt.data", qos: .userInitiated)
  private let videoOutput = AVCaptureVideoDataOutput()
  private let depthOutput = AVCaptureDepthDataOutput()
  private let motion = CMMotionManager()
  private let context = CIContext(options: [.workingColorSpace: NSNull()])
  private let correlator = PhaseCorrelator(side: BeltSpeedCamera.side)
  private var device: AVCaptureDevice?

  // Only touched on dataQueue.
  private var videoSize = CGSize(width: 1920, height: 1440)
  private var videoCamera: PinholeCamera?
  private let planes = BeltPlaneTracker()
  private var patch: BeltPatch?
  private var occluded = 1.0
  /// Where the patch is centred, normalised to the video (0…1).
  private var target: CGPoint?
  private var lastTime: Double?
  private var frameTimes: [Double] = []
  private var status = Status()
  private var log: FileHandle?

  /// Where on the video (normalised 0…1) the patch is centred; kept for
  /// the next measurement.
  func aim(at point: CGPoint) {
    UserDefaults.standard.set([Double(point.x), Double(point.y)], forKey: "belt_speed_aim")
    dataQueue.async {
      self.target = point
      self.patch = nil
      self.correlator.reset()
    }
  }

  func resetDistance() { dataQueue.async { self.estimator.reset() } }

  /// The flashlight on the belt: a plain black belt shows its grain only
  /// when lit. On by default.
  private(set) var light = true
  func setLight(_ on: Bool) {
    light = on
    sessionQueue.async {
      self.applyLight()
      // The exposure follows the new brightness.
      self.sessionQueue.asyncAfter(deadline: .now() + 0.6) { self.shortenExposure() }
    }
  }

  private func applyLight() {
    guard let device, device.hasTorch, (try? device.lockForConfiguration()) != nil else { return }
    if light {
      try? device.setTorchModeOn(level: AVCaptureDevice.maxAvailableTorchLevel)
    } else {
      device.torchMode = .off
    }
    device.unlockForConfiguration()
  }

  /// Calibrates against the treadmill's own display: the speed now shown,
  /// in km/h.
  func calibrate(kmh: Double) {
    dataQueue.async {
      guard let v = self.status.reading?.speed, v > 0.3 else { return }
      let raw = v / self.estimator.scale
      self.estimator.scale = kmh / 3.6 / raw
      UserDefaults.standard.set(self.estimator.scale, forKey: "belt_speed_scale")
    }
  }

  func setLogging(_ on: Bool) -> String? {
    var name: String?
    dataQueue.sync {
      if on {
        let folder = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
          .appendingPathComponent("belt_speed", isDirectory: true)
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMdd-HHmmss"
        let url = folder.appendingPathComponent("belt-\(formatter.string(from: Date())).csv")
        FileManager.default.createFile(
          atPath: url.path,
          contents: "time,du,dv,elapsed,prominence,occluded,rotation,speed,distance,state,confidence,scale,light\n"
            .data(using: .utf8))
        log = try? FileHandle(forWritingTo: url)
        log?.seekToEndOfFile()
        name = url.lastPathComponent
      } else {
        try? log?.close()
        log = nil
      }
    }
    return name
  }

  private var observers: [NSObjectProtocol] = []

  func start() {
    let center = NotificationCenter.default
    observers = [
      center.addObserver(forName: AVCaptureSession.runtimeErrorNotification, object: session, queue: nil) {
        [weak self] note in
        let error = note.userInfo?[AVCaptureSessionErrorKey] as? NSError
        NSLog("[BeltSpeed] session error %@", error?.localizedDescription ?? "?")
        self?.dataQueue.async { self?.status.error = "session error \(error?.code ?? 0)" }
      },
      center.addObserver(forName: AVCaptureSession.wasInterruptedNotification, object: session, queue: nil) {
        [weak self] note in
        let reason = (note.userInfo?[AVCaptureSessionInterruptionReasonKey] as? Int) ?? -1
        NSLog("[BeltSpeed] session interrupted reason %d", reason)
        self?.dataQueue.async { self?.status.error = "interrupted \(reason)" }
      },
      center.addObserver(forName: AVCaptureSession.interruptionEndedNotification, object: session, queue: nil) {
        [weak self] _ in
        NSLog("[BeltSpeed] session interruption ended")
        self?.dataQueue.async { self?.status.error = nil }
      },
    ]
    NSLog("[BeltSpeed] start")
    estimator.scale = UserDefaults.standard.object(forKey: "belt_speed_scale") as? Double ?? 1
    // The belt's length, learned from its label in earlier sessions.
    estimator.rawLengths = UserDefaults.standard.array(forKey: "belt_lengths_raw") as? [Double] ?? []
    if let aim = UserDefaults.standard.array(forKey: "belt_speed_aim") as? [Double], aim.count == 2 {
      dataQueue.async {
        self.target = CGPoint(x: aim[0], y: aim[1])
      }
    }
    sessionQueue.async {
      self.configure()
      self.session.startRunning()
      self.applyLight()
      // Exposure: as short as the light allows, so the moving belt is sharp.
      // It is measured once the automatic exposure has settled on the lit
      // belt.
      self.sessionQueue.asyncAfter(deadline: .now() + 1.5) { self.shortenExposure() }
    }
    if motion.isDeviceMotionAvailable {
      motion.deviceMotionUpdateInterval = 1.0 / 60
      motion.startDeviceMotionUpdates()
    }
  }

  func stop() {
    NSLog("[BeltSpeed] stop")
    observers.forEach { NotificationCenter.default.removeObserver($0) }
    observers = []
    motion.stopDeviceMotionUpdates()
    sessionQueue.async {
      if let device = self.device, device.hasTorch, (try? device.lockForConfiguration()) != nil {
        device.torchMode = .off
        device.unlockForConfiguration()
      }
      self.session.stopRunning()
    }
    _ = setLogging(false)
  }

  private func configure() {
    guard let device = BeltSpeedCamera.device(),
      let input = try? AVCaptureDeviceInput(device: device)
    else { return }
    self.device = device
    session.beginConfiguration()
    session.sessionPreset = .inputPriority
    if session.canAddInput(input) { session.addInput(input) }
    videoOutput.videoSettings = [
      kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_420YpCbCr8BiPlanarFullRange
    ]
    videoOutput.alwaysDiscardsLateVideoFrames = true
    videoOutput.setSampleBufferDelegate(self, queue: dataQueue)
    if session.canAddOutput(videoOutput) { session.addOutput(videoOutput) }
    depthOutput.isFilteringEnabled = true
    depthOutput.alwaysDiscardsLateDepthData = true
    depthOutput.setDelegate(self, callbackQueue: dataQueue)
    if session.canAddOutput(depthOutput) { session.addOutput(depthOutput) }

    // The fastest format with depth, at most 1920 wide.
    let formats = device.formats.filter {
      !$0.supportedDepthDataFormats.isEmpty
        && CMVideoFormatDescriptionGetDimensions($0.formatDescription).width <= 1920
    }
    let best = formats.max { a, b in
      let fa = a.videoSupportedFrameRateRanges.map(\.maxFrameRate).max() ?? 0
      let fb = b.videoSupportedFrameRateRanges.map(\.maxFrameRate).max() ?? 0
      if fa != fb { return fa < fb }
      return CMVideoFormatDescriptionGetDimensions(a.formatDescription).width
        < CMVideoFormatDescriptionGetDimensions(b.formatDescription).width
    }
    if let best, (try? device.lockForConfiguration()) != nil {
      device.activeFormat = best
      if let depth = best.supportedDepthDataFormats
        .filter({ CMFormatDescriptionGetMediaSubType($0.formatDescription) == kCVPixelFormatType_DepthFloat32 })
        .max(by: {
          CMVideoFormatDescriptionGetDimensions($0.formatDescription).width
            < CMVideoFormatDescriptionGetDimensions($1.formatDescription).width
        })
      {
        device.activeDepthDataFormat = depth
      }
      let fps = best.videoSupportedFrameRateRanges.map(\.maxFrameRate).max() ?? 30
      device.activeVideoMinFrameDuration = CMTime(value: 1, timescale: CMTimeScale(fps))
      device.activeVideoMaxFrameDuration = CMTime(value: 1, timescale: CMTimeScale(fps))
      device.unlockForConfiguration()
      let d = CMVideoFormatDescriptionGetDimensions(best.formatDescription)
      dataQueue.async { self.videoSize = CGSize(width: Int(d.width), height: Int(d.height)) }
    }
    session.commitConfiguration()
  }

  private func shortenExposure() {
    guard let device, (try? device.lockForConfiguration()) != nil else { return }
    // From the automatic exposure for the current light.
    if device.exposureMode == .custom, device.isExposureModeSupported(.continuousAutoExposure) {
      device.exposureMode = .continuousAutoExposure
      device.unlockForConfiguration()
      sessionQueue.asyncAfter(deadline: .now() + 0.8) { self.shortenExposure() }
      return
    }
    let format = device.activeFormat
    let wanted = CMTimeMaximum(format.minExposureDuration, CMTime(value: 1, timescale: 1000))
    let now = device.exposureDuration.seconds
    let iso = min(format.maxISO, max(format.minISO, device.iso * Float(now / wanted.seconds)))
    device.setExposureModeCustom(duration: wanted, iso: iso) { _ in }
    device.unlockForConfiguration()
    let text = String(format: "1/%.0f s ISO %.0f", 1 / wanted.seconds, iso)
    dataQueue.async { self.status.exposure = text }
  }

  // MARK: Depth: the belt's plane and what covers the patch.

  func depthDataOutput(
    _ output: AVCaptureDepthDataOutput, didOutput depthData: AVDepthData, timestamp: CMTime,
    connection: AVCaptureConnection
  ) {
    let depth = depthData.converting(toDepthDataType: kCVPixelFormatType_DepthFloat32)
    guard let calibration = depth.cameraCalibrationData else { return }
    let k = calibration.intrinsicMatrix
    let reference = calibration.intrinsicMatrixReferenceDimensions
    let full = PinholeCamera(
      fx: Double(k[0][0]), fy: Double(k[1][1]), cx: Double(k[2][0]), cy: Double(k[2][1]))
    videoCamera = full.scaled(Double(videoSize.width) / Double(reference.width))

    let map = depth.depthDataMap
    CVPixelBufferLockBaseAddress(map, .readOnly)
    defer { CVPixelBufferUnlockBaseAddress(map, .readOnly) }
    let w = CVPixelBufferGetWidth(map), h = CVPixelBufferGetHeight(map)
    let row = CVPixelBufferGetBytesPerRow(map) / MemoryLayout<Float32>.size
    guard let base = CVPixelBufferGetBaseAddress(map)?.assumingMemoryBound(to: Float32.self)
    else { return }
    let camera = full.scaled(Double(w) / Double(reference.width))
    let centre = target ?? CGPoint(x: 0.5, y: 0.5)
    let aim = (u: Double(centre.x) * Double(videoSize.width), v: Double(centre.y) * Double(videoSize.height))
    let au = aim.u * Double(w) / Double(videoSize.width)
    let av = aim.v * Double(h) / Double(videoSize.height)

    // The plane from the depth around the aimed point. A leg in front of
    // the belt does not move it: see [BeltPlaneTracker].
    var points: [simd_double3] = []
    let reach = w / 4
    for y in stride(from: max(0, Int(av) - reach), to: min(h, Int(av) + reach), by: 3) {
      for x in stride(from: max(0, Int(au) - reach), to: min(w, Int(au) + reach), by: 3) {
        let z = Double(base[y * row + x])
        guard z.isFinite, z > 0.1, z < 5 else { continue }
        points.append(camera.ray(u: Double(x), v: Double(y)) * z)
      }
    }
    guard let fitted = planes.update(points, time: timestamp.seconds) else { return }
    status.distanceToBelt = fitted.intersect(camera.ray(u: au, v: av)).map { simd_length($0) }

    // The patch is placed once and moved only when the aim changes or the
    // belt's plane shifts by more than 2 cm.
    if let videoCamera,
      let candidate = BeltPatch(
        plane: fitted, camera: videoCamera, u: aim.u, v: aim.v, size: BeltSpeedCamera.patchSize)
    {
      if patch == nil || simd_distance(patch!.center, candidate.center) > 0.02 {
        patch = candidate
        correlator.reset()
      }
    }
    guard let patch else { return }

    // The share of the patch covered by something above the belt.
    var inside = 0, covered = 0
    for y in stride(from: 0, to: h, by: 2) {
      for x in stride(from: 0, to: w, by: 2) {
        let z = Double(base[y * row + x])
        guard z.isFinite, z > 0.1 else { continue }
        let p = camera.ray(u: Double(x), v: Double(y)) * z
        // Where the ray meets the belt decides whether it looks at the patch.
        guard let onBelt = fitted.intersect(p), patch.contains(onBelt) else { continue }
        inside += 1
        if fitted.height(of: p) > 0.03 { covered += 1 }
      }
    }
    occluded = inside == 0 ? 1 : Double(covered) / Double(inside)
  }

  // MARK: Video: the belt's movement.

  func captureOutput(
    _ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection
  ) {
    guard let buffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
    let time = CMSampleBufferGetPresentationTimeStamp(sampleBuffer).seconds
    frameTimes.append(time)
    frameTimes.removeAll { time - $0 > 1 }
    status.fps = Double(frameTimes.count)
    let rotation = motion.deviceMotion.map { simd_length(simd_double3($0.rotationRate.x, $0.rotationRate.y, $0.rotationRate.z)) } ?? 0
    status.rotation = rotation

    guard let patch, let videoCamera else {
      publish()
      return
    }
    let height = Double(CVPixelBufferGetHeight(buffer))
    // Corners in CoreImage coordinates (origin bottom left).
    func point(_ s: Double, _ t: Double) -> CGPoint {
      let p = videoCamera.project(patch.corner(s, t))
      return CGPoint(x: p.u, y: height - p.v)
    }
    let tl = point(-1, 1), tr = point(1, 1), bl = point(-1, -1), br = point(1, -1)
    status.corners = [tl, tr, br, bl].map {
      CGPoint(x: $0.x / videoSize.width, y: (height - $0.y) / height)
    }
    let image = CIImage(cvPixelBuffer: buffer)
    guard [tl, tr, bl, br].allSatisfy({ image.extent.contains($0) }) else {
      // The patch does not fit in the picture.
      correlator.reset()
      lastTime = nil
      publish()
      return
    }
    let straight = image.applyingFilter(
      "CIPerspectiveCorrection",
      parameters: [
        "inputTopLeft": CIVector(cgPoint: tl), "inputTopRight": CIVector(cgPoint: tr),
        "inputBottomLeft": CIVector(cgPoint: bl), "inputBottomRight": CIVector(cgPoint: br),
      ]
    ).applyingFilter("CIColorControls", parameters: [kCIInputSaturationKey: 0])
    let side = CGFloat(BeltSpeedCamera.side)
    let e = straight.extent
    let small = straight
      .transformed(by: CGAffineTransform(translationX: -e.minX, y: -e.minY))
      .transformed(by: CGAffineTransform(scaleX: side / e.width, y: side / e.height))
    var bytes = [UInt8](repeating: 0, count: BeltSpeedCamera.side * BeltSpeedCamera.side)
    context.render(
      small, toBitmap: &bytes, rowBytes: BeltSpeedCamera.side,
      bounds: CGRect(x: 0, y: 0, width: side, height: side), format: .L8, colorSpace: nil)

    let elapsed = lastTime.map { time - $0 } ?? 0
    lastTime = time
    guard let shift = correlator.shift(bytes.map { Float($0) }) else {
      publish()
      return
    }
    let metres = BeltSpeedCamera.patchSize / Double(BeltSpeedCamera.side)
    let frame = BeltShift(
      time: time, du: shift.dx * metres, dv: shift.dy * metres, elapsed: elapsed,
      prominence: shift.prominence, occluded: occluded, rotation: rotation)
    let lengths = estimator.rawLengths.count
    let reading = estimator.add(frame)
    if estimator.rawLengths.count != lengths {
      UserDefaults.standard.set(estimator.rawLengths, forKey: "belt_lengths_raw")
    }
    status.reading = reading
    status.prominence = shift.prominence
    status.occluded = occluded
    if let log {
      let line = String(
        format: "%.4f,%.5f,%.5f,%.4f,%.2f,%.3f,%.3f,%@,%.2f,%@,%.2f,%.4f,%d\n", time, frame.du,
        frame.dv, elapsed, shift.prominence, occluded, rotation,
        reading.speed.map { String(format: "%.3f", $0) } ?? "", reading.distance,
        reading.state.rawValue, reading.confidence, estimator.scale,
        (device?.isTorchActive ?? false) ? 1 : 0)
      log.write(line.data(using: .utf8)!)
    }
    publish()
  }

  private var lastPublished = 0.0
  private var lastTorchRestart = 0.0
  private func publish() {
    let now = CACurrentMediaTime()
    guard now - lastPublished > 0.2 else { return }
    lastPublished = now
    if let device {
      status.torchOn = device.isTorchActive
      status.torchAllowed = device.isTorchAvailable
      // iOS or the session switched the light off although it is wanted:
      // on again, at most every two seconds.
      if light && !device.isTorchActive && device.isTorchAvailable && now - lastTorchRestart > 2 {
        lastTorchRestart = now
        status.torchRestarts += 1
        log?.write("# light restarted\n".data(using: .utf8)!)
        sessionQueue.async { self.applyLight() }
      }
    }
    let snapshot = status
    DispatchQueue.main.async { self.onStatus?(snapshot) }
  }
}

/// The measuring screen: the camera with the patch, the speed, the pace,
/// the distance and what the measurement is doing.
final class BeltSpeedViewController: UIViewController {
  private let camera = BeltSpeedCamera()
  private lazy var preview = AVCaptureVideoPreviewLayer(session: camera.session)
  private let patchLayer = CAShapeLayer()
  private let speedLabel = UILabel()
  private let detailLabel = UILabel()
  private let diagnosticsLabel = UILabel()
  private var logButton: UIButton!
  private var lightButton: UIButton!
  private var logging = false

  override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .portrait }
  override var prefersStatusBarHidden: Bool { true }

  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .black
    preview.videoGravity = .resizeAspect
    view.layer.addSublayer(preview)
    patchLayer.strokeColor = UIColor.systemGreen.cgColor
    patchLayer.fillColor = UIColor.systemGreen.withAlphaComponent(0.12).cgColor
    patchLayer.lineWidth = 2
    view.layer.addSublayer(patchLayer)

    speedLabel.font = .monospacedDigitSystemFont(ofSize: 56, weight: .bold)
    speedLabel.textColor = .white
    detailLabel.font = .monospacedDigitSystemFont(ofSize: 20, weight: .semibold)
    detailLabel.textColor = .white
    diagnosticsLabel.font = .monospacedSystemFont(ofSize: 12, weight: .regular)
    diagnosticsLabel.textColor = .white
    diagnosticsLabel.numberOfLines = 0
    let info = UIStackView(arrangedSubviews: [speedLabel, detailLabel, diagnosticsLabel])
    info.axis = .vertical
    info.spacing = 4
    info.backgroundColor = UIColor.black.withAlphaComponent(0.45)
    info.layoutMargins = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)
    info.isLayoutMarginsRelativeArrangement = true
    info.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(info)

    func button(_ title: String, _ action: Selector) -> UIButton {
      var config = UIButton.Configuration.filled()
      config.title = title
      config.baseBackgroundColor = UIColor.white.withAlphaComponent(0.2)
      let b = UIButton(configuration: config)
      b.addTarget(self, action: action, for: .touchUpInside)
      return b
    }
    logButton = button("Log", #selector(toggleLog))
    lightButton = button("Light off", #selector(toggleLight))
    let buttons = UIStackView(arrangedSubviews: [
      button("Close", #selector(close)), button("Reset", #selector(reset)),
      button("Calibrate", #selector(calibrate)), lightButton, logButton,
    ])
    buttons.distribution = .fillEqually
    buttons.spacing = 8
    buttons.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(buttons)
    NSLayoutConstraint.activate([
      info.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 12),
      info.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -12),
      info.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
      buttons.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 12),
      buttons.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -12),
      buttons.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12),
    ])
    view.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapped(_:))))
    speedLabel.text = "–"
    detailLabel.text = "Tap the belt to place the patch"

    camera.onStatus = { [weak self] in self?.show($0) }
  }

  override func viewDidLayoutSubviews() {
    super.viewDidLayoutSubviews()
    preview.frame = view.bounds
    if let connection = preview.connection, connection.isVideoRotationAngleSupported(90) {
      connection.videoRotationAngle = 90
    }
  }

  override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)
    UIApplication.shared.isIdleTimerDisabled = true
    camera.start()
  }

  override func viewDidDisappear(_ animated: Bool) {
    super.viewDidDisappear(animated)
    camera.stop()
    UIApplication.shared.isIdleTimerDisabled = false
  }

  private func show(_ s: BeltSpeedCamera.Status) {
    if let r = s.reading {
      if let v = r.speed {
        speedLabel.text = String(format: r.held ? "%.1f km/h ·" : "%.1f km/h", v * 3.6)
        let pace = v > 0.3 ? 1000 / v : 0
        detailLabel.text =
          (v > 0.3 ? String(format: "%d:%02d /km", Int(pace) / 60, Int(pace) % 60) : "--:-- /km")
          + String(format: "   %.0f m", r.distance)
      } else {
        speedLabel.text = "– km/h"
        detailLabel.text = String(format: "%.0f m", r.distance)
      }
      diagnosticsLabel.text = String(
        format: "%@  confidence %.2f  invalid %.0f s  belt length %@  laps %d\nfps %.0f  peak %.1f  covered %.0f%%  shake %.2f rad/s\nbelt %@  scale %.3f  %@  %@\n%@",
        r.state.rawValue, r.confidence, r.invalidSeconds,
        r.beltLength.map { String(format: "%.2f m", $0) } ?? "–", r.laps, s.fps, s.prominence, s.occluded * 100,
        s.rotation, s.distanceToBelt.map { String(format: "%.2f m", $0) } ?? "–", camera.estimator.scale,
        s.exposure, thermal(), lightText(s))
    } else {
      diagnosticsLabel.text = String(
        format: "%@\nfps %.0f  belt %@  %@\n%@", s.corners.isEmpty ? "finding the belt…" : "starting…",
        s.fps, s.distanceToBelt.map { String(format: "%.2f m", $0) } ?? "–", thermal(), lightText(s))
    }
    let path = UIBezierPath()
    for (i, c) in s.corners.enumerated() {
      let p = preview.layerPointConverted(fromCaptureDevicePoint: c)
      if i == 0 { path.move(to: p) } else { path.addLine(to: p) }
    }
    if !s.corners.isEmpty { path.close() }
    patchLayer.path = path.cgPath
  }

  private func lightText(_ s: BeltSpeedCamera.Status) -> String {
    let wanted = camera.light ? "wanted on" : "wanted off"
    let actual = !s.torchAllowed ? "blocked by iOS (warm)" : s.torchOn ? "on" : "off"
    return "light \(actual), \(wanted), switched on again \(s.torchRestarts)×"
  }

  private func thermal() -> String {
    switch ProcessInfo.processInfo.thermalState {
    case .nominal: return "cool"
    case .fair: return "warm"
    case .serious: return "hot"
    case .critical: return "critical"
    @unknown default: return ""
    }
  }

  @objc private func tapped(_ g: UITapGestureRecognizer) {
    let p = preview.captureDevicePointConverted(fromLayerPoint: g.location(in: view))
    guard (0...1).contains(p.x), (0...1).contains(p.y) else { return }
    camera.aim(at: p)
  }

  @objc private func close() { dismiss(animated: true) }
  @objc private func reset() { camera.resetDistance() }

  @objc private func toggleLight() {
    camera.setLight(!camera.light)
    lightButton.configuration?.title = camera.light ? "Light off" : "Light on"
  }

  @objc private func toggleLog() {
    logging.toggle()
    let name = camera.setLogging(logging)
    logButton.configuration?.title = logging ? "Stop log" : "Log"
    if let name { detailLabel.text = name }
  }

  @objc private func calibrate() {
    let alert = UIAlertController(
      title: "Calibrate", message: "The speed the treadmill shows now, in km/h", preferredStyle: .alert)
    alert.addTextField { $0.keyboardType = .decimalPad }
    alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
    alert.addAction(
      UIAlertAction(title: "Set", style: .default) { [weak self] _ in
        let text = alert.textFields?.first?.text?.replacingOccurrences(of: ",", with: ".") ?? ""
        if let kmh = Double(text), kmh > 0 { self?.camera.calibrate(kmh: kmh) }
      })
    present(alert, animated: true)
  }
}
