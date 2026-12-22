import Accelerate
import Foundation
import simd

/// The treadmill belt as the camera sees it: a plane in camera coordinates
/// (x right, y down, z forward, metres), found in the LiDAR depth map.
/// Everything here is plain maths, so that it can be tested without a
/// camera.
struct BeltPlane {
  /// Unit normal; `normal · X + offset = 0` for points X on the plane.
  let normal: simd_double3
  let offset: Double

  /// Signed distance of [point] from the plane, positive on the camera's
  /// side: a foot above the belt is positive.
  func height(of point: simd_double3) -> Double {
    let s = simd_dot(normal, point) + offset
    return offset >= 0 ? s : -s
  }

  /// Where the ray through [direction] from the camera meets the plane;
  /// nil when it runs parallel to it or meets it behind the camera.
  func intersect(_ direction: simd_double3) -> simd_double3? {
    let denominator = simd_dot(normal, direction)
    guard abs(denominator) > 1e-9 else { return nil }
    let t = -offset / denominator
    return t > 0 ? direction * t : nil
  }

  /// Least squares fit of z = a·x + b·y + c to [points], then a refit
  /// without the points more than [tolerance] metres off the first fit
  /// (feet, legs). Nil with fewer than 30 points or a degenerate fit.
  static func fit(_ points: [simd_double3], tolerance: Double = 0.03) -> BeltPlane? {
    guard let first = fitOnce(points) else { return nil }
    let kept = points.filter { abs(first.height(of: $0)) <= tolerance }
    return kept.count >= points.count / 2 ? fitOnce(kept) ?? first : first
  }

  private static func fitOnce(_ points: [simd_double3]) -> BeltPlane? {
    guard points.count >= 30 else { return nil }
    var m = simd_double3x3()
    var v = simd_double3()
    for p in points {
      let row = simd_double3(p.x, p.y, 1)
      m += simd_double3x3(rows: [row * row.x, row * row.y, row * row.z])
      v += row * p.z
    }
    guard abs(m.determinant) > 1e-12 else { return nil }
    let abc = m.inverse * v
    // z = a x + b y + c  ⇔  a x + b y − z + c = 0
    let raw = simd_double3(abc.x, abc.y, -1)
    let length = simd_length(raw)
    return BeltPlane(normal: raw / length, offset: abc.z / length)
  }

  /// The share of [points] within [tolerance] metres of the plane.
  func share(of points: [simd_double3], tolerance: Double = 0.03) -> Double {
    guard !points.isEmpty else { return 0 }
    return Double(points.filter { abs(height(of: $0)) <= tolerance }.count) / Double(points.count)
  }

  /// Whether [other] is the same plane, give or take [distance] metres and
  /// [degrees].
  func near(_ other: BeltPlane, distance: Double = 0.02, degrees: Double = 3) -> Bool {
    let cosine = simd_dot(normal, other.normal)
    return abs(offset - other.offset) <= distance && cosine >= cos(degrees * .pi / 180)
  }
}

/// The belt's plane over the frames. The phone stands still, and so does
/// the plane: a leg in front of the camera can fill most of the depth map,
/// and a fit on it would lift the belt to the leg, move the patch and hide
/// the foot on it. A fit counts only when most points lie on it and it is
/// near the plane there is; a different plane counts once it has held for
/// [settle] seconds (the phone was moved).
final class BeltPlaneTracker {
  var settle = 2.0
  private(set) var plane: BeltPlane?
  private var candidate: (plane: BeltPlane, since: Double)?

  func reset() {
    plane = nil
    candidate = nil
  }

  /// The plane after the depth points of one frame at [time] seconds.
  func update(_ points: [simd_double3], time: Double) -> BeltPlane? {
    guard let fitted = BeltPlane.fit(points), fitted.share(of: points) >= 0.5 else { return plane }
    guard let current = plane, !current.near(fitted) else {
      plane = fitted
      candidate = nil
      return plane
    }
    if let c = candidate, c.plane.near(fitted) {
      if time - c.since >= settle {
        plane = fitted
        candidate = nil
      }
    } else {
      candidate = (fitted, time)
    }
    return plane
  }
}

/// A pinhole camera: focal lengths and principal point in pixels.
struct PinholeCamera {
  let fx, fy, cx, cy: Double

  /// The direction from the camera through pixel (u, v).
  func ray(u: Double, v: Double) -> simd_double3 {
    simd_double3((u - cx) / fx, (v - cy) / fy, 1)
  }

  /// The pixel a point in camera coordinates is seen at.
  func project(_ p: simd_double3) -> (u: Double, v: Double) {
    (fx * p.x / p.z + cx, fy * p.y / p.z + cy)
  }

  /// The same camera for an image scaled by [factor] (a depth map is
  /// smaller than the video frame).
  func scaled(_ factor: Double) -> PinholeCamera {
    PinholeCamera(fx: fx * factor, fy: fy * factor, cx: cx * factor, cy: cy * factor)
  }
}

/// The square patch of belt that is measured: [size] metres on a side,
/// centred where the ray through the chosen pixel meets the belt. Its
/// corners are returned in image pixels, so the patch can be cut out and
/// straightened to a top-down view in which one pixel is a known length.
struct BeltPatch {
  let center: simd_double3
  let axisU, axisV: simd_double3
  let size: Double

  init?(plane: BeltPlane, camera: PinholeCamera, u: Double, v: Double, size: Double) {
    guard let c = plane.intersect(camera.ray(u: u, v: v)) else { return nil }
    // The image's x axis laid onto the belt, and the belt's own second axis.
    let x = simd_double3(1, 0, 0)
    let onPlane = x - plane.normal * simd_dot(plane.normal, x)
    guard simd_length(onPlane) > 1e-6 else { return nil }
    center = c
    axisU = simd_normalize(onPlane)
    axisV = simd_normalize(simd_cross(plane.normal, axisU))
    self.size = size
  }

  /// Corner on the belt at (s, t) in units of half the size, each −1 or 1.
  func corner(_ s: Double, _ t: Double) -> simd_double3 {
    center + axisU * (s * size / 2) + axisV * (t * size / 2)
  }

  /// Whether a point on (or above) the belt lies inside the patch.
  func contains(_ p: simd_double3) -> Bool {
    let d = p - center
    return abs(simd_dot(d, axisU)) <= size / 2 && abs(simd_dot(d, axisV)) <= size / 2
  }
}

/// How far one square grey image is shifted against the previous one, by
/// phase correlation: the peak of the inverse transform of the normalised
/// cross-power spectrum. The images are side × side, side a power of two.
///
/// What does not move is taken out first: each image less the running mean
/// of the last frames. A lamp's glare on the belt and the sensor's own noise
/// pattern stay put in the picture and would otherwise outweigh the faint
/// grain of a moving black belt, reading as a belt standing still.
final class PhaseCorrelator {
  /// How fast the running mean follows: a time constant of 1/[follow]
  /// frames.
  var follow: Float = 0.1
  /// Frames to build the running mean before shifts are measured.
  var warmUp = 10
  /// Off only to compare: then what stays put counts too.
  var removeStatic = true
  /// Shifts of at most this many pixels are not looked for. What blinks
  /// in place (a lamp's flicker on the belt) leaves a peak at zero that the
  /// running mean cannot take out; a treadmill belt at its slowest still
  /// moves farther than this between frames. Zero turns this off.
  var ignoreBelow = 1.5
  private var background: [Float]?
  private var seen = 0
  let side: Int
  private let log2Side: vDSP_Length
  private let setup: FFTSetup
  private let window: [Float]
  private var previous: (real: [Float], imag: [Float])?

  init(side: Int) {
    precondition(side > 0 && side & (side - 1) == 0, "side must be a power of two")
    self.side = side
    log2Side = vDSP_Length(log2(Double(side)))
    setup = vDSP_create_fftsetup(log2Side, FFTRadix(kFFTRadix2))!
    // A 2-D Hann window keeps the patch's edges from looking like a shift
    // of zero.
    let hann = (0..<side).map { 0.5 - 0.5 * cos(2 * Float.pi * Float($0) / Float(side)) }
    var w = [Float](repeating: 0, count: side * side)
    for y in 0..<side { for x in 0..<side { w[y * side + x] = hann[x] * hann[y] } }
    window = w
  }

  deinit { vDSP_destroy_fftsetup(setup) }

  func reset() {
    previous = nil
    background = nil
    seen = 0
  }

  /// The shift of [pixels] (row-major, side × side) against the previous
  /// image in pixels, with the peak's prominence (its height over the
  /// next-highest peak away from it, 1 when there is no clear peak); nil
  /// for the first image.
  func shift(_ pixels: [Float]) -> (dx: Double, dy: Double, prominence: Double)? {
    let n = side * side
    // Less what stays put: the running mean of the last frames.
    var moving = pixels
    if !removeStatic {
      seen = warmUp
    } else if var b = background {
      for i in 0..<n {
        moving[i] = pixels[i] - b[i]
        b[i] += follow * (pixels[i] - b[i])
      }
      background = b
    } else {
      background = pixels
    }
    seen += 1
    guard seen > warmUp else { return nil }
    var mean: Float = 0
    vDSP_meanv(moving, 1, &mean, vDSP_Length(n))
    var real = [Float](repeating: 0, count: n)
    for i in 0..<n { real[i] = (moving[i] - mean) * window[i] }
    var imag = [Float](repeating: 0, count: n)
    fft(&real, &imag, inverse: false)
    defer { previous = (real, imag) }
    guard let (pr, pi) = previous else { return nil }

    // R = F_previous · conj(F_current), normalised to unit magnitude.
    var cr = [Float](repeating: 0, count: n)
    var ci = [Float](repeating: 0, count: n)
    for i in 0..<n {
      let a = pr[i], b = pi[i], c = real[i], d = -imag[i]
      let re = a * c - b * d, im = a * d + b * c
      let m = sqrt(re * re + im * im) + 1e-12
      cr[i] = re / m
      ci[i] = im / m
    }
    fft(&cr, &ci, inverse: true)

    // Near zero: within [ignoreBelow] pixels of no shift, wrapped around.
    func still(_ i: Int) -> Bool {
      let y = i / side, x = i % side
      let ax = min(x, side - x), ay = min(y, side - y)
      return ignoreBelow > 0 && Double(ax) <= ignoreBelow && Double(ay) <= ignoreBelow
    }
    var best = -1
    for i in 0..<n where !still(i) && (best < 0 || cr[i] > cr[best]) { best = i }
    let by = best / side, bx = best % side
    // The highest value at least three pixels from the peak, not at zero.
    var second: Float = 0
    for i in 0..<n where !still(i) {
      let y = i / side, x = i % side
      let ddx = min(abs(x - bx), side - abs(x - bx)), ddy = min(abs(y - by), side - abs(y - by))
      if (ddx > 2 || ddy > 2) && cr[i] > second { second = cr[i] }
    }
    func at(_ x: Int, _ y: Int) -> Double {
      Double(cr[((y + side) % side) * side + (x + side) % side])
    }
    // A parabola through the peak and its neighbours, along each axis.
    func refine(_ l: Double, _ c: Double, _ r: Double) -> Double {
      let denominator = l - 2 * c + r
      return abs(denominator) < 1e-12 ? 0 : 0.5 * (l - r) / denominator
    }
    let fx = Double(bx) + refine(at(bx - 1, by), at(bx, by), at(bx + 1, by))
    let fy = Double(by) + refine(at(bx, by - 1), at(bx, by), at(bx, by + 1))
    // The peak sits at minus the shift, wrapped around the image.
    func signed(_ p: Double) -> Double {
      let wrapped = p > Double(side) / 2 ? p - Double(side) : p
      return -wrapped
    }
    let peak = Double(cr[best])
    let prominence = second > 0 ? peak / Double(second) : 1
    return (signed(fx), signed(fy), prominence)
  }

  private func fft(_ real: inout [Float], _ imag: inout [Float], inverse: Bool) {
    real.withUnsafeMutableBufferPointer { r in
      imag.withUnsafeMutableBufferPointer { i in
        var split = DSPSplitComplex(realp: r.baseAddress!, imagp: i.baseAddress!)
        vDSP_fft2d_zip(
          setup, &split, 1, 0, log2Side, log2Side,
          FFTDirection(inverse ? kFFTDirection_Inverse : kFFTDirection_Forward))
      }
    }
  }
}

/// One frame's measurement of the belt.
struct BeltShift {
  /// Seconds since some fixed moment (the frame's presentation time).
  let time: Double
  /// The belt's movement since the previous frame on the belt, metres, in
  /// the patch's two axes.
  let du, dv: Double
  /// Seconds since the previous frame.
  let elapsed: Double
  /// How clear the correlation peak was (1 = no clear peak).
  let prominence: Double
  /// The share of the patch covered by something above the belt (feet).
  let occluded: Double
  /// The phone's rotation rate, radians per second (vibration).
  let rotation: Double
}

/// The states a measurement goes through.
enum BeltTracking: String {
  case initializing, calibrating, tracking, lowConfidence, lap, held, trackingLost, stopped,
    unavailable
}

/// Turns frame shifts into a belt speed: frames that are blurred, covered
/// or shaken are left out, the belt's direction is learned from the
/// movement itself, the speed is the median over the last second, and the
/// distance only grows over stretches the speed was measured.
///
/// A belt with texture in one place only (a label) is a lap marker: each
/// pass of the label through the patch is measured, the belt's length is
/// the label's speed times the time to its next pass (the shortest
/// consistent value, so a pass hidden by a foot does not double it), and
/// from then on the speed is that length over the time of a revolution,
/// held between passes. When the label's own speed disagrees with the
/// revolution's by more than a fifth for two seconds, the treadmill changed
/// speed, and the label's speed counts.
final class BeltSpeedEstimator {
  struct Reading {
    let speed: Double?  // m/s along the belt; nil when not measured
    let held: Bool  // the last measured speed, not measured now
    let distance: Double  // metres over measured stretches
    let invalidSeconds: Double
    let confidence: Double  // 0…1
    let state: BeltTracking
    let beltLength: Double?  // metres, once learned from the label
    let laps: Int
  }

  var minProminence = 2.0
  var maxOccluded = 0.15
  var maxRotation = 0.35
  /// Multiplies every speed; 1 until a known treadmill speed calibrates it.
  var scale = 1.0
  /// How long the last measured speed is held while the belt shows no
  /// texture, before a revolution's time is known.
  var holdSeconds = 3.0
  /// Clear frames within the last second that make a speed, and that make
  /// a pass of the label.
  var minFrames = 5
  /// Without clear frames for this long, the label has passed.
  var passGap = 0.3
  /// How long the measured speed has to disagree with the revolution's
  /// before it counts.
  var changeSeconds = 2.0

  /// Belt lengths measured from single revolutions, before calibration
  /// (multiplied by [scale] when used); kept by [reset].
  var rawLengths: [Double] = []

  private var recent: [(time: Double, speed: Double, valid: Bool, prominence: Double)] = []
  private var direction: simd_double2?
  private var directionSum = simd_double2()
  private(set) var distance = 0.0
  private(set) var invalidSeconds = 0.0
  private var lastTime: Double?
  private var lastSpeed: Double?
  private var measured: (time: Double, speed: Double)?
  // The label: the clear frames of the pass under way, and the last pass.
  private var pass: [(time: Double, raw: Double)] = []
  private var lastClear: Double?
  private var lastPass: (time: Double, raw: Double)?
  private var lap: (time: Double, speed: Double, period: Double)?
  // Since when the measured speed disagrees with the revolution's, and when
  // it last did.
  private var disagreeing: (since: Double, last: Double)?
  private(set) var laps = 0

  func reset() {
    disagreeing = nil
    recent = []
    direction = nil
    directionSum = simd_double2()
    distance = 0
    invalidSeconds = 0
    lastTime = nil
    lastSpeed = nil
    measured = nil
    pass = []
    lastClear = nil
    lastPass = nil
    lap = nil
    laps = 0
  }

  /// The belt's length, once at least three revolutions agree: the median
  /// of the measurements within 15 % of the shortest.
  var beltLength: Double? {
    guard rawLengths.count >= 3, let shortest = rawLengths.min() else { return nil }
    let near = rawLengths.filter { $0 <= shortest * 1.15 }.sorted()
    guard near.count >= 3 else { return nil }
    return near[near.count / 2] * scale
  }

  /// Adds one frame; the reading reflects the last second.
  func add(_ s: BeltShift) -> Reading {
    let valid = s.elapsed > 0 && s.elapsed < 0.2 && s.prominence >= minProminence
      && s.occluded <= maxOccluded && s.rotation <= maxRotation
    let velocity = simd_double2(s.du, s.dv) / max(s.elapsed, 1e-6)
    // The belt moves one way: learn which from the first clear movement.
    if valid && simd_length(velocity) > 0.3 {
      directionSum += simd_normalize(velocity) * simd_length(velocity)
      if simd_length(directionSum) > 3 { direction = simd_normalize(directionSum) }
    }
    let along = direction.map { simd_dot(velocity, $0) } ?? simd_length(velocity)
    recent.append((s.time, along * scale, valid, s.prominence))
    recent.removeAll { s.time - $0.time > 1.0 }
    trackLabel(time: s.time, raw: along, clear: valid && along > 0.3)

    let good = recent.filter { $0.valid }.map { $0.speed }.sorted()
    let share = Double(good.count) / Double(max(recent.count, 1))
    // A label passing the patch gives a few clear frames a revolution;
    // their share of the second only lowers the confidence.
    var speed: Double? = good.count < minFrames ? nil : good[good.count / 2]
    if let v = speed, abs(v) < 0.05 { speed = 0 }
    if let v = speed, v < 0 { speed = nil }  // against the learned direction
    var held = false
    var fromLap = false
    if let v = speed {
      // The revolution's speed is the finer one, while the label agrees,
      // and until it has disagreed for [changeSeconds]: a foot swinging
      // through the patch disagrees for a moment only.
      if let l = lap, v > 0 {
        if abs(l.speed - v) / v < 0.2 {
          disagreeing = nil
        } else if let d = disagreeing, s.time - d.last <= passGap {
          disagreeing = (d.since, s.time)
        } else {
          disagreeing = (s.time, s.time)
        }
        if s.time - (disagreeing?.since ?? s.time) < changeSeconds {
          speed = l.speed
          fromLap = true
        }
      }
      measured = (s.time, speed!)
    } else if let l = lap, s.time - l.time <= max(holdSeconds, 1.5 * l.period + passGap) {
      speed = l.speed
      fromLap = true
    } else if let m = measured, s.time - m.time <= holdSeconds {
      speed = m.speed
      held = true
    }

    if let t = lastTime {
      let dt = s.time - t
      if dt > 0 && dt < 1 {
        if let v = speed, let p = lastSpeed { distance += (v + p) / 2 * dt } else { invalidSeconds += dt }
      }
    }
    lastTime = s.time
    lastSpeed = speed

    let prominence = recent.map { $0.prominence }.sorted()[recent.count / 2]
    let confidence =
      speed == nil
      ? 0 : fromLap ? 0.9 : held ? 0.5 : min(1, share * min(1, prominence / (2 * minProminence)))
    let state: BeltTracking
    if direction == nil && speed.map({ $0 > 0.3 }) != true {
      state = speed == 0 ? .stopped : .calibrating
    } else if speed == nil {
      state = .trackingLost
    } else if speed == 0 {
      state = .stopped
    } else if fromLap {
      state = .lap
    } else if held {
      state = .held
    } else {
      state = confidence < 0.5 ? .lowConfidence : .tracking
    }
    return Reading(
      speed: speed, held: held, distance: distance, invalidSeconds: invalidSeconds,
      confidence: confidence, state: state, beltLength: beltLength, laps: laps)
  }

  /// Collects the clear frames of a pass of the label; when the pass is
  /// over, measures the revolution since the last one.
  private func trackLabel(time: Double, raw: Double, clear: Bool) {
    if clear {
      pass.append((time, raw))
      lastClear = time
      return
    }
    guard let last = lastClear, time - last > passGap, !pass.isEmpty else { return }
    let frames = pass
    pass = []
    guard frames.count >= minFrames else { return }
    let current = (
      time: frames.map(\.time).sorted()[frames.count / 2],
      raw: frames.map(\.raw).sorted()[frames.count / 2]
    )
    defer { lastPass = current }
    guard let previous = lastPass else { return }
    let elapsed = current.time - previous.time
    guard elapsed > 0.2 else { return }
    // The distance the label travelled, from its speed at both passes.
    let travelled = (current.raw + previous.raw) / 2 * elapsed
    if let length = beltLength.map({ $0 / scale }) {
      // Revolutions in between: more than one when a foot hid a pass.
      let turns = max(1, (travelled / length).rounded())
      // A pass that does not fit the belt is something else (a foot).
      guard abs(travelled / turns - length) / length < 0.15 else { return }
      rawLengths.append(travelled / turns)
      rawLengths = Array(rawLengths.suffix(30))
      let period = elapsed / turns
      lap = (current.time, length * scale / period, period)
      laps += Int(turns)
    } else if abs(current.raw - previous.raw) / max(current.raw, previous.raw) < 0.15,
      (1.0...10.0).contains(travelled)
    {
      rawLengths.append(travelled)
    }
  }
}
