import AVFoundation
import CoreLocation
import ImageIO
import Flutter
import HealthKit
import PDFKit
import UIKit
import UserNotifications
import Vision
// Needed for FlutterLocalNotificationsPlugin.setPluginRegistrantCallback.
import flutter_local_notifications
// The plugins the headless workout check uses.
import device_info_plus
import flutter_secure_storage_darwin
import health
import shared_preferences_foundation

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Local notifications (the post-training HRV reminder) show and report
    // their actions through this delegate, also while the app is running.
    UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    // HealthKit expects observer queries to be set up on every launch, also
    // when it launched the app in the background for a new workout.
    HealthWorkoutObserver.shared.startIfEnabled()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    // Lets the action isolate reach the plugins when the app is not in front.
    FlutterLocalNotificationsPlugin.setPluginRegistrantCallback { (registry) in
      GeneratedPluginRegistrant.register(with: registry)
    }
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "ActivityRecordingChannel") {
      ActivityRecordingChannel.shared.attach(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "RecordingActivityChannel") {
      RecordingActivityChannel.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "FjeliaLoad") {
      LoadChannel.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "SpeechChannel") {
      SpeechChannel.shared.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "LocalModelChannel") {
      LocalModelChannel.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "BeltSpeedChannel") {
      BeltSpeedChannel.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PdfTextChannel") {
      PdfTextChannel.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "WorkoutTextChannel") {
      WorkoutTextChannel.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "MediaChannel") {
      MediaChannel.register(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "ActivityFileChannel") {
      ActivityFileChannel.shared.attach(registrar: registrar)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "CoachLinkChannel") {
      CoachLinkChannel.shared.attach(registrar: registrar)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "HealthWorkoutObserver") {
      HealthWorkoutObserver.shared.attach(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PolarPushChannel") {
      PolarPushChannel.shared.attach(registrar: registrar)
    }
  }
}

/// "New Polar workout" pushes: push.fjelia.com turns Polar's webhook into an
/// APNs push. This hands the device token to Dart and reports a push that
/// arrived or was tapped; Dart then syncs Polar. A tap that launched the app
/// waits in `pendingOpen` until Dart asks for it.
final class PolarPushChannel: NSObject, FlutterPlugin {
  static let shared = PolarPushChannel()
  private var channel: FlutterMethodChannel?
  private var tokenResult: FlutterResult?
  private var pendingOpen = false
  /// The relay push ("message" or "plan") whose tap launched the app.
  private var pendingRelayOpen: String?

  static func register(with registrar: FlutterPluginRegistrar) {}

  func attach(registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "fjelia/polar_push", binaryMessenger: registrar.messenger())
    self.channel = channel
    registrar.addApplicationDelegate(self)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { return }
      switch call.method {
      case "register":
        // Answered by the didRegister/didFail callbacks below.
        self.tokenResult?(FlutterError(code: "superseded", message: nil, details: nil))
        self.tokenResult = result
        UIApplication.shared.registerForRemoteNotifications()
      case "environment":
        result(PolarPushChannel.apnsEnvironment)
      case "takeOpened":
        result(self.pendingOpen)
        self.pendingOpen = false
      case "badge":
        // The unread messages on the app icon; at zero the "new message"
        // notifications leave Notification Center as well.
        let count = (call.arguments as? Int) ?? 0
        let center = UNUserNotificationCenter.current()
        center.setBadgeCount(count)
        if count == 0 {
          center.getDeliveredNotifications { delivered in
            let ids = delivered.filter(PolarPushChannel.isRelayMessage).map { $0.request.identifier }
            center.removeDeliveredNotifications(withIdentifiers: ids)
          }
        }
        result(nil)
      case "takeMessagesOpened":
        result(self.pendingRelayOpen)
        self.pendingRelayOpen = nil
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  func application(
    _ application: UIApplication,
    didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
  ) {
    tokenResult?(deviceToken.map { String(format: "%02x", $0) }.joined())
    tokenResult = nil
  }

  func application(
    _ application: UIApplication,
    didFailToRegisterForRemoteNotificationsWithError error: Error
  ) {
    tokenResult?(FlutterError(code: "apns_unavailable", message: error.localizedDescription, details: nil))
    tokenResult = nil
  }

  /// The APNs environment the device token belongs to. A development-signed
  /// build (Xcode, flutter run) embeds a profile with aps-environment
  /// development and gets sandbox tokens; TestFlight and App Store builds
  /// carry no embedded profile and use production.
  static let apnsEnvironment: String = {
    guard let url = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
      let data = try? Data(contentsOf: url),
      let text = String(data: data, encoding: .isoLatin1),
      let start = text.range(of: "<?xml"),
      let end = text.range(of: "</plist>"),
      let plist = try? PropertyListSerialization.propertyList(
        from: Data(text[start.lowerBound..<end.upperBound].utf8), format: nil) as? [String: Any],
      let entitlements = plist["Entitlements"] as? [String: Any]
    else { return "production" }
    return entitlements["aps-environment"] as? String == "development" ? "sandbox" : "production"
  }()

  /// A silent push from the relay (no content, only content-available):
  /// something waits for this device. Dart fetches it; iOS gives about 30
  /// seconds.
  func application(
    _ application: UIApplication,
    didReceiveRemoteNotification userInfo: [AnyHashable: Any],
    fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void
  ) -> Bool {
    guard userInfo["type"] == nil, let channel else { return false }
    channel.invokeMethod("wake", arguments: nil) { result in
      completionHandler((result as? Bool) == true ? .newData : .noData)
    }
    return true
  }

  private static func isPolar(_ notification: UNNotification) -> Bool {
    notification.request.content.userInfo["type"] as? String == "polar_exercise"
  }

  /// The relay's "new message" push: says only that a message came.
  private static func isRelayMessage(_ notification: UNNotification) -> Bool {
    relayKind(notification) == "message"
  }

  /// "message" or "plan" for the relay's visible pushes, else nil.
  private static func relayKind(_ notification: UNNotification) -> String? {
    notification.request.content.userInfo["relay"] as? String
  }

  // flutter_local_notifications ignores pushes that are not its own and
  // leaves the completion handler to us.
  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    // In front the app is listening and shows it itself.
    if PolarPushChannel.relayKind(notification) != nil {
      completionHandler([])
      return
    }
    guard PolarPushChannel.isPolar(notification) else { return }
    channel?.invokeMethod("received", arguments: nil)
    completionHandler([.banner, .list, .sound])
  }

  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    if let kind = PolarPushChannel.relayKind(response.notification) {
      // A running app switches at once; one this tap launched asks for it
      // (twice is harmless: the same tab).
      pendingRelayOpen = kind
      channel?.invokeMethod("messagesOpened", arguments: kind)
      completionHandler()
      return
    }
    guard PolarPushChannel.isPolar(response.notification) else { return }
    pendingOpen = true
    channel?.invokeMethod("opened", arguments: nil)
    completionHandler()
  }
}

/// A user-started workout can receive GPS and BLE events while locked. This
/// does not use a finite UIApplication background task or keep the screen on.
/// A 24 h blood pressure series asks only to keep running ("keepAlive"): a
/// coarse location session (about 3 km), whose fixes are not passed on, with
/// the blue indicator showing, so that its hourly timer fires while locked.
final class ActivityRecordingChannel: NSObject, CLLocationManagerDelegate {
  static let shared = ActivityRecordingChannel()
  private let manager = CLLocationManager()
  private var channel: FlutterMethodChannel?
  private var session: CLBackgroundActivitySession?
  private var recordingGPS = false
  private var keepingAlive = false

  /// Who opened the session that is on, and when; and the last one a killed
  /// app left behind, to find out why the arrow stayed.
  private static let openKey = "fjelia.location_session_open"
  private static let leftKey = "fjelia.location_session_left"
  private static let recordedKey = "fjelia.location_session_recorded"

  func attach(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "fjelia/activity_recording", binaryMessenger: messenger)
    self.channel = channel
    manager.delegate = self
    manager.activityType = .fitness
    manager.desiredAccuracy = kCLLocationAccuracyBest
    manager.distanceFilter = 3
    manager.pausesLocationUpdatesAutomatically = false
    manager.showsBackgroundLocationIndicator = true
    manager.allowsBackgroundLocationUpdates = false
    // A session left open when the app was killed or replaced by an install
    // during a recording stays with iOS, arrow showing, until the app ends
    // it; at launch nothing records yet, and a recording opens a new one.
    // Only then: opening one to end it would itself show the arrow.
    let defaults = UserDefaults.standard
    // Versions before this one kept no record: cleaned up once, unseen.
    let unknown = defaults.bool(forKey: Self.recordedKey) ? nil : "unknown"
    defaults.set(true, forKey: Self.recordedKey)
    if let left = defaults.string(forKey: Self.openKey) ?? unknown {
      CLBackgroundActivitySession().invalidate()
      manager.stopUpdatingLocation()
      defaults.removeObject(forKey: Self.openKey)
      defaults.set(left, forKey: Self.leftKey)
      NSLog("[Fjelia] location: leftover background session ended at launch (\(left))")
    }
    NotificationCenter.default.addObserver(
      forName: UIApplication.willTerminateNotification, object: nil, queue: .main
    ) { [weak self] _ in self?.endSession() }
    channel.setMethodCallHandler { [weak self] call, result in
      if call.method == "clock" {
        var info = mach_timebase_info_data_t()
        mach_timebase_info(&info)
        result(Int64(Double(mach_continuous_time()) * Double(info.numer) / Double(info.denom) / 1_000_000))
        return
      }
      guard let self, call.method == "configure", let args = call.arguments as? [String: Any] else {
        result(FlutterMethodNotImplemented)
        return
      }
      let active = args["active"] as? Bool == true
      let gps = active && args["gps"] as? Bool == true
      let keepAlive = active && !gps && args["keepAlive"] as? Bool == true
      if (gps && !self.recordingGPS) || (keepAlive && !self.keepingAlive) {
        guard CLLocationManager.locationServicesEnabled(),
          [.authorizedWhenInUse, .authorizedAlways].contains(self.manager.authorizationStatus) else {
          result(FlutterError(code: "location_permission", message: "Allow location access to record GPS.", details: nil))
          return
        }
        // A workout's route wants every metre; staying awake wants none.
        self.manager.desiredAccuracy = gps ? kCLLocationAccuracyBest : kCLLocationAccuracyThreeKilometers
        // The auto-pause needs a fix each second also when standing still.
        let everyFix = args["everyFix"] as? Bool == true
        self.manager.distanceFilter =
          !gps ? CLLocationDistanceMax : everyFix ? kCLDistanceFilterNone : 3
        self.manager.allowsBackgroundLocationUpdates = true
        if self.session == nil { self.session = CLBackgroundActivitySession() }
        self.recordingGPS = gps
        self.keepingAlive = keepAlive
        let owners = args["owners"] as? String ?? "?"
        UserDefaults.standard.set(
          "\(owners) \(ISO8601DateFormatter().string(from: Date()))", forKey: Self.openKey)
        self.manager.startUpdatingLocation()
        NSLog("[Fjelia] location: background session on (gps \(gps), keepAlive \(keepAlive))")
      } else if !gps && !keepAlive {
        self.endSession()
      }
      result(nil)
    }
  }

  /// Also when the athlete closes the app: iOS would keep the arrow showing.
  private func endSession() {
    recordingGPS = false
    keepingAlive = false
    manager.stopUpdatingLocation()
    manager.allowsBackgroundLocationUpdates = false
    guard let session else { return }
    session.invalidate()
    self.session = nil
    UserDefaults.standard.removeObject(forKey: Self.openKey)
    NSLog("[Fjelia] location: background session off")
  }

  func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    guard recordingGPS else { return }
    for location in locations where location.horizontalAccuracy >= 0 {
      var fix: [String: Any] = [
        "t": location.timestamp.timeIntervalSince1970 * 1000,
        "lat": location.coordinate.latitude, "lng": location.coordinate.longitude,
        "accuracy": location.horizontalAccuracy,
      ]
      if location.verticalAccuracy >= 0 && location.verticalAccuracy <= 20 {
        fix["altitude"] = location.altitude
      }
      if location.speed >= 0 { fix["speed"] = location.speed }
      channel?.invokeMethod("location", arguments: fix)
    }
  }

  func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
    guard recordingGPS else { return }
    channel?.invokeMethod("error", arguments: "location_unavailable")
  }
}

/// Console photos are recognized on the phone; no image is uploaded.
final class WorkoutTextChannel {
  static func register(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "fjelia/workout_text", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "recognize", let path = call.arguments as? String else {
        result(FlutterMethodNotImplemented)
        return
      }
      DispatchQueue.global(qos: .userInitiated).async {
        do {
          let url = URL(fileURLWithPath: path)
          guard let source = CGImageSourceCreateWithURL(url as CFURL, nil) else {
            throw NSError(domain: "WorkoutText", code: 1)
          }
          let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any]
          let raw = (properties?[kCGImagePropertyOrientation] as? NSNumber)?.uint32Value ?? 1
          let orientation = CGImagePropertyOrientation(rawValue: raw) ?? .up
          let request = VNRecognizeTextRequest()
          request.recognitionLevel = .accurate
          request.usesLanguageCorrection = false
          request.automaticallyDetectsLanguage = true
          try VNImageRequestHandler(url: url, orientation: orientation).perform([request])
          let lines: [[String: Any]] = (request.results ?? []).compactMap { observation in
            guard let text = observation.topCandidates(1).first?.string else { return nil }
            let box = observation.boundingBox
            return ["text": text, "left": box.minX, "top": 1 - box.maxY,
                    "width": box.width, "height": box.height]
          }
          DispatchQueue.main.async { result(lines) }
        } catch {
          DispatchQueue.main.async {
            result(FlutterError(code: "workout_photo", message: "Could not read this photo. Try a clearer image or enter the values.", details: nil))
          }
        }
      }
    }
  }
}

/// Wakes Fjelia when a workout reaches Apple Health, so the nutrition and
/// post-workout HRV reminders are scheduled without opening the app.
///
/// While the app's engine is alive the check runs there (`workoutsChanged`).
/// When iOS launched the app in the background, a headless engine runs the
/// Dart entry point `healthBackgroundMain`, which calls `done` when finished.
final class HealthWorkoutObserver {
  static let shared = HealthWorkoutObserver()

  private static let enabledKey = "fjelia.healthBackgroundDelivery"
  private static let channelName = "fjelia/health_background"
  /// iOS gives a woken app about 30 seconds; Dart stops after 22.
  private static let budget: TimeInterval = 26
  /// How long a launch may take to bring up the app's own engine.
  private static let engineGrace: TimeInterval = 2

  private let store = HKHealthStore()
  private var query: HKObserverQuery?
  private var mainChannel: FlutterMethodChannel?
  private var headless: FlutterEngine?
  private var headlessChannel: FlutterMethodChannel?
  private var completions: [HKObserverQueryCompletionHandler] = []
  private var running = false
  private var again = false
  private var runId = 0
  private var backgroundTask: UIBackgroundTaskIdentifier = .invalid

  func startIfEnabled() {
    if UserDefaults.standard.bool(forKey: Self.enabledKey) { start() }
  }

  /// The app's own engine. Dart turns delivery on or off through it.
  func attach(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "setEnabled", let on = call.arguments as? Bool else {
        result(FlutterMethodNotImplemented)
        return
      }
      self?.setEnabled(on)
      result(nil)
    }
    mainChannel = channel
  }

  private func setEnabled(_ on: Bool) {
    UserDefaults.standard.set(on, forKey: Self.enabledKey)
    if on { start() } else { stop() }
  }

  private func start() {
    guard HKHealthStore.isHealthDataAvailable(), query == nil else { return }
    let type = HKObjectType.workoutType()
    let query = HKObserverQuery(sampleType: type, predicate: nil) { [weak self] _, completion, error in
      if let error {
        NSLog("[HealthBackground] observer error: \(error.localizedDescription)")
        completion()
        return
      }
      DispatchQueue.main.async {
        guard let self else { return completion() }
        self.workoutsChanged(completion)
      }
    }
    store.execute(query)
    self.query = query
    store.enableBackgroundDelivery(for: type, frequency: .immediate) { ok, error in
      if !ok {
        NSLog("[HealthBackground] delivery not enabled: \(error?.localizedDescription ?? "-")")
      }
    }
  }

  private func stop() {
    if let query { store.stop(query) }
    query = nil
    store.disableBackgroundDelivery(for: HKObjectType.workoutType()) { _, _ in }
  }

  private func workoutsChanged(_ completion: @escaping HKObserverQueryCompletionHandler) {
    // Health data is encrypted while the phone is locked. Without the
    // completion call, HealthKit delivers again later.
    guard UIApplication.shared.isProtectedDataAvailable else { return }
    completions.append(completion)
    if running {
      again = true
      return
    }
    run()
  }

  private func run() {
    running = true
    again = false
    runId += 1
    let id = runId
    if backgroundTask == .invalid {
      backgroundTask = UIApplication.shared.beginBackgroundTask(withName: "HealthWorkout") {
        [weak self] in
        self?.finish(id)
        self?.endBackgroundTask()
      }
    }
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.budget) { [weak self] in
      self?.finish(id)
    }
    if let channel = mainChannel {
      ask(channel, id)
      return
    }
    // A normal launch connects a scene and starts the app's engine shortly;
    // its own sync covers the workout. Only a background launch has neither.
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.engineGrace) { [weak self] in
      guard let self, self.running, id == self.runId else { return }
      if let channel = self.mainChannel {
        self.ask(channel, id)
      } else if UIApplication.shared.connectedScenes.isEmpty {
        self.startHeadless(id)
      } else {
        self.finish(id)
      }
    }
  }

  private func ask(_ channel: FlutterMethodChannel, _ id: Int) {
    channel.invokeMethod("workoutsChanged", arguments: nil) { [weak self] _ in
      self?.finish(id)
    }
  }

  private func startHeadless(_ id: Int) {
    let engine = FlutterEngine(name: "health-background", project: nil, allowHeadlessExecution: true)
    let channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: engine.binaryMessenger)
    channel.setMethodCallHandler { [weak self] call, result in
      result(nil)
      if call.method == "done" { self?.finish(id) }
    }
    headless = engine
    headlessChannel = channel
    guard engine.run(withEntrypoint: "healthBackgroundMain") else {
      NSLog("[HealthBackground] headless engine did not start")
      finish(id)
      return
    }
    // Only what the check needs: no Bluetooth, location or web views.
    func add(_ name: String, _ register: (FlutterPluginRegistrar) -> Void) {
      if let registrar = engine.registrar(forPlugin: name) { register(registrar) }
    }
    add("HealthPlugin") { HealthPlugin.register(with: $0) }
    add("FPPDeviceInfoPlusPlugin") { FPPDeviceInfoPlusPlugin.register(with: $0) }
    add("SharedPreferencesPlugin") { SharedPreferencesPlugin.register(with: $0) }
    add("FlutterSecureStorageDarwinPlugin") { FlutterSecureStorageDarwinPlugin.register(with: $0) }
    add("FlutterLocalNotificationsPlugin") { FlutterLocalNotificationsPlugin.register(with: $0) }
  }

  private func finish(_ id: Int) {
    guard running, id == runId else { return }
    running = false
    headlessChannel?.setMethodCallHandler(nil)
    headlessChannel = nil
    headless?.destroyContext()
    headless = nil
    let done = completions
    completions = []
    done.forEach { $0() }
    // A workout that arrived during the run gets its own check.
    if again {
      run()
      return
    }
    endBackgroundTask()
  }

  private func endBackgroundTask() {
    guard backgroundTask != .invalid else { return }
    UIApplication.shared.endBackgroundTask(backgroundTask)
    backgroundTask = .invalid
  }
}

/// Reads the text of a PDF with PDFKit for the Dart side (`PdfTextExtractor`).
final class PdfTextChannel {
  static func register(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "fjelia/pdf_text", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "pages", let path = call.arguments as? String else {
        result(FlutterMethodNotImplemented)
        return
      }
      DispatchQueue.global(qos: .userInitiated).async {
        guard let document = PDFDocument(url: URL(fileURLWithPath: path)) else {
          DispatchQueue.main.async {
            result(FlutterError(code: "open_failed", message: "Could not open the PDF.", details: nil))
          }
          return
        }
        let pages = (0..<document.pageCount).map { document.page(at: $0)?.string ?? "" }
        DispatchQueue.main.async { result(pages) }
      }
    }
  }
}

/// Receives FIT, GPX and TCX files opened in Fjelia (share sheet, Files app,
/// AirDrop). Each file is copied to the temporary folder and its path kept
/// until Dart takes it (`ActivityFileInbox` in activity_file_import_provider).
final class ActivityFileChannel: NSObject, FlutterSceneLifeCycleDelegate {
  static let shared = ActivityFileChannel()

  private static let extensions: Set<String> = ["fit", "gpx", "tcx"]
  private var channel: FlutterMethodChannel?
  private var pending: [String] = []

  func attach(registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "fjelia/activity_files", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "takePending", let self else {
        result(FlutterMethodNotImplemented)
        return
      }
      result(self.pending)
      self.pending.removeAll()
    }
    self.channel = channel
    registrar.addSceneDelegate(self)
  }

  func scene(
    _ scene: UIScene, willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions?
  ) -> Bool {
    _ = receive(connectionOptions?.urlContexts ?? [])
    return false
  }

  func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) -> Bool {
    return receive(URLContexts)
  }

  private func receive(_ contexts: Set<UIOpenURLContext>) -> Bool {
    var received = false
    for url in contexts.map(\.url) where url.isFileURL {
      guard Self.extensions.contains(url.pathExtension.lowercased()) else { continue }
      let scoped = url.startAccessingSecurityScopedResource()
      defer { if scoped { url.stopAccessingSecurityScopedResource() } }
      let folder = FileManager.default.temporaryDirectory
        .appendingPathComponent("opened_activities", isDirectory: true)
      let copy = folder.appendingPathComponent(
        "\(UUID().uuidString.prefix(8))-\(url.lastPathComponent)")
      do {
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        try FileManager.default.copyItem(at: url, to: copy)
        pending.append(copy.path)
        received = true
      } catch {
        NSLog("[ActivityFile] could not copy \(url.lastPathComponent): \(error)")
      }
      // Files handed over by copy land in Documents/Inbox; don't keep them.
      if url.path.contains("/Documents/Inbox/") {
        try? FileManager.default.removeItem(at: url)
      }
    }
    if received { channel?.invokeMethod("opened", arguments: nil) }
    return received
  }
}

/// Receives coaching invitations opened in Fjelia (fjelia://link?…, from the
/// page at www.fjelia.com/link/). Each is kept until Dart takes it
/// (`CoachLinkInbox` in coach_link_inbox.dart).
final class CoachLinkChannel: NSObject, FlutterSceneLifeCycleDelegate {
  static let shared = CoachLinkChannel()

  private var channel: FlutterMethodChannel?
  private var pending: [String] = []

  func attach(registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "fjelia/links", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "takePending", let self else {
        result(FlutterMethodNotImplemented)
        return
      }
      result(self.pending)
      self.pending.removeAll()
    }
    self.channel = channel
    registrar.addSceneDelegate(self)
  }

  func scene(
    _ scene: UIScene, willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions?
  ) -> Bool {
    _ = receive(connectionOptions?.urlContexts ?? [])
    return false
  }

  func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) -> Bool {
    return receive(URLContexts)
  }

  private func receive(_ contexts: Set<UIOpenURLContext>) -> Bool {
    let links = contexts.map(\.url).filter { $0.scheme == "fjelia" && $0.host == "link" }
    guard !links.isEmpty else { return false }
    pending.append(contentsOf: links.map(\.absoluteString))
    channel?.invokeMethod("opened", arguments: nil)
    return true
  }
}

/// Thumbnails and size of photos and videos, and videos converted to 1080p,
/// for the media attached to activities (`MediaService` on the Dart side).
final class MediaChannel {
  static func register(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "fjelia/media", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard let args = call.arguments as? [String: Any],
        let path = args["path"] as? String
      else {
        result(FlutterMethodNotImplemented)
        return
      }
      let url = URL(fileURLWithPath: path)
      switch call.method {
      case "thumbnail":
        guard let out = args["out"] as? String else {
          result(FlutterMethodNotImplemented)
          return
        }
        let side = CGFloat(args["max"] as? Int ?? 480)
        if args["video"] as? Bool ?? false {
          videoThumbnail(url, out: URL(fileURLWithPath: out), side: side, result: result)
        } else {
          photoThumbnail(url, out: URL(fileURLWithPath: out), side: side, result: result)
        }
      case "preparePhoto":
        guard let out = args["out"] as? String else {
          result(FlutterMethodNotImplemented)
          return
        }
        let side = CGFloat(args["max"] as? Int ?? 2560)
        preparePhoto(url, out: URL(fileURLWithPath: out), side: side, result: result)
      case "transcodeVideo":
        guard let out = args["out"] as? String else {
          result(FlutterMethodNotImplemented)
          return
        }
        transcode(url, out: URL(fileURLWithPath: out), result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  private static func reply(_ result: @escaping FlutterResult, _ value: Any?) {
    DispatchQueue.main.async { result(value) }
  }

  private static func photoThumbnail(
    _ url: URL, out: URL, side: CGFloat, result: @escaping FlutterResult
  ) {
    DispatchQueue.global(qos: .userInitiated).async {
      guard let image = UIImage(contentsOfFile: url.path) else {
        reply(result, FlutterError(code: "open_failed", message: "Unreadable photo.", details: nil))
        return
      }
      let size = image.size
      let scale = min(1, side / max(size.width, size.height))
      let target = CGSize(width: size.width * scale, height: size.height * scale)
      let thumb = image.preparingThumbnail(of: target) ?? image
      do {
        try thumb.jpegData(compressionQuality: 0.8)?.write(to: out)
        reply(result, ["width": Int(size.width), "height": Int(size.height)])
      } catch {
        reply(result, FlutterError(code: "write_failed", message: "\(error)", details: nil))
      }
    }
  }

  private static func videoThumbnail(
    _ url: URL, out: URL, side: CGFloat, result: @escaping FlutterResult
  ) {
    Task {
      do {
        let asset = AVURLAsset(url: url)
        let duration = try await asset.load(.duration)
        var width = 0
        var height = 0
        if let track = try await asset.loadTracks(withMediaType: .video).first {
          let (natural, transform) = try await track.load(.naturalSize, .preferredTransform)
          let shown = natural.applying(transform)
          width = Int(abs(shown.width))
          height = Int(abs(shown.height))
        }
        let generator = AVAssetImageGenerator(asset: asset)
        generator.appliesPreferredTrackTransform = true
        generator.maximumSize = CGSize(width: side, height: side)
        let time = CMTime(seconds: min(1, duration.seconds / 2), preferredTimescale: 600)
        let (image, _) = try await generator.image(at: time)
        try UIImage(cgImage: image).jpegData(compressionQuality: 0.8)?.write(to: out)
        var info: [String: Any] = [
          "width": width, "height": height,
          "durationMs": Int((duration.seconds * 1000).rounded()),
        ]
        // When and where it was filmed, as the camera wrote it.
        for item in try await asset.load(.commonMetadata) {
          if item.commonKey == .commonKeyCreationDate,
            let date = try await item.load(.dateValue)
          {
            info["takenAt"] = Int(date.timeIntervalSince1970 * 1000)
          }
          if item.commonKey == .commonKeyLocation,
            let iso = try await item.load(.stringValue),
            let place = parseIso6709(iso)
          {
            info["lat"] = place.0
            info["lng"] = place.1
          }
        }
        reply(result, info)
      } catch {
        reply(result, FlutterError(code: "thumbnail_failed", message: "\(error)", details: nil))
      }
    }
  }

  /// "+52.3740+009.7380+070.000/" → (52.374, 9.738).
  private static func parseIso6709(_ text: String) -> (Double, Double)? {
    let pattern = #"([+-]\d+(?:\.\d+)?)([+-]\d+(?:\.\d+)?)"#
    guard let regex = try? NSRegularExpression(pattern: pattern),
      let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)),
      let latRange = Range(match.range(at: 1), in: text),
      let lngRange = Range(match.range(at: 2), in: text),
      let lat = Double(text[latRange]), let lng = Double(text[lngRange]),
      abs(lat) <= 90, abs(lng) <= 180
    else { return nil }
    return (lat, lng)
  }

  /// The photo as JPEG of at most [side] px, the right way up, together with
  /// when and where it was taken (EXIF/GPS), which the picker's own scaling
  /// would drop.
  private static func preparePhoto(
    _ url: URL, out: URL, side: CGFloat, result: @escaping FlutterResult
  ) {
    DispatchQueue.global(qos: .userInitiated).async {
      guard let source = CGImageSourceCreateWithURL(url as CFURL, nil) else {
        reply(result, FlutterError(code: "open_failed", message: "Unreadable photo.", details: nil))
        return
      }
      let props =
        CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any] ?? [:]
      let options: [CFString: Any] = [
        kCGImageSourceCreateThumbnailFromImageAlways: true,
        kCGImageSourceCreateThumbnailWithTransform: true,
        kCGImageSourceThumbnailMaxPixelSize: side,
      ]
      guard let image = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary),
        let data = UIImage(cgImage: image).jpegData(compressionQuality: 0.85)
      else {
        reply(result, FlutterError(code: "resize_failed", message: "Photo not converted.", details: nil))
        return
      }
      do {
        try data.write(to: out)
      } catch {
        reply(result, FlutterError(code: "write_failed", message: "\(error)", details: nil))
        return
      }
      var info: [String: Any] = ["width": image.width, "height": image.height]
      let exif = props[kCGImagePropertyExifDictionary] as? [CFString: Any]
      if let original = exif?[kCGImagePropertyExifDateTimeOriginal] as? String {
        let format = DateFormatter()
        format.locale = Locale(identifier: "en_US_POSIX")
        format.dateFormat = "yyyy:MM:dd HH:mm:ss"
        // EXIF time is the camera's local time; an offset says which zone.
        if let offset = exif?[kCGImagePropertyExifOffsetTimeOriginal] as? String {
          format.dateFormat = "yyyy:MM:dd HH:mm:ssZZZZZ"
          if let date = format.date(from: original + offset) {
            info["takenAt"] = Int(date.timeIntervalSince1970 * 1000)
          }
        } else if let date = format.date(from: original) {
          info["takenAt"] = Int(date.timeIntervalSince1970 * 1000)
        }
      }
      if let gps = props[kCGImagePropertyGPSDictionary] as? [CFString: Any],
        let lat = gps[kCGImagePropertyGPSLatitude] as? Double,
        let lng = gps[kCGImagePropertyGPSLongitude] as? Double
      {
        let north = (gps[kCGImagePropertyGPSLatitudeRef] as? String ?? "N") != "S"
        let east = (gps[kCGImagePropertyGPSLongitudeRef] as? String ?? "E") != "W"
        info["lat"] = north ? lat : -lat
        info["lng"] = east ? lng : -lng
      }
      reply(result, info)
    }
  }

  /// At most 1920×1080, H.264 in MP4. A video that is already smaller keeps
  /// its size. Returns false when the export fails; the caller then keeps
  /// the original.
  private static func transcode(_ url: URL, out: URL, result: @escaping FlutterResult) {
    let asset = AVURLAsset(url: url)
    guard
      let session = AVAssetExportSession(
        asset: asset, presetName: AVAssetExportPreset1920x1080)
    else {
      reply(result, false)
      return
    }
    try? FileManager.default.removeItem(at: out)
    session.outputURL = out
    session.outputFileType = .mp4
    session.shouldOptimizeForNetworkUse = true
    session.exportAsynchronously {
      reply(result, session.status == .completed)
    }
  }
}

/// What the app has cost so far, for the record of its own load
/// (`load_log.dart`): processor time, wake-ups and memory as iOS counts them,
/// and how warm and charged the phone is.
enum LoadChannel {
  static func register(messenger: FlutterBinaryMessenger) {
    UIDevice.current.isBatteryMonitoringEnabled = true
    let channel = FlutterMethodChannel(name: "fjelia/load", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "read", let values = read() else {
        result(FlutterMethodNotImplemented)
        return
      }
      result(values)
    }
  }

  private static func read() -> [String: Any]? {
    var power = task_power_info_data_t()
    var powerCount = mach_msg_type_number_t(
      MemoryLayout<task_power_info_data_t>.size / MemoryLayout<natural_t>.size)
    let powerRead = withUnsafeMutablePointer(to: &power) {
      $0.withMemoryRebound(to: integer_t.self, capacity: Int(powerCount)) {
        task_info(mach_task_self_, task_flavor_t(TASK_POWER_INFO), $0, &powerCount)
      }
    }
    var memory = task_vm_info_data_t()
    var memoryCount = mach_msg_type_number_t(
      MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<natural_t>.size)
    let memoryRead = withUnsafeMutablePointer(to: &memory) {
      $0.withMemoryRebound(to: integer_t.self, capacity: Int(memoryCount)) {
        task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &memoryCount)
      }
    }
    guard powerRead == KERN_SUCCESS, memoryRead == KERN_SUCCESS else { return nil }
    // Counted in the processor's own ticks.
    var base = mach_timebase_info_data_t()
    mach_timebase_info(&base)
    let ticks = Double(power.total_user + power.total_system)
    let device = UIDevice.current
    let thermal: String
    switch ProcessInfo.processInfo.thermalState {
    case .nominal: thermal = "nominal"
    case .fair: thermal = "fair"
    case .serious: thermal = "serious"
    case .critical: thermal = "critical"
    @unknown default: thermal = "unknown"
    }
    return [
      "cpu": ticks * Double(base.numer) / Double(base.denom) / 1e9,
      "wakeups": Int(power.task_platform_idle_wakeups + power.task_interrupt_wakeups),
      "memory": Int(memory.phys_footprint),
      "thermal": thermal,
      "battery": Double(device.batteryLevel),
      "charging": device.batteryState == .charging || device.batteryState == .full,
    ]
  }
}
