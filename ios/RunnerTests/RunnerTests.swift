import Flutter
import UIKit
import XCTest
import simd

@testable import Runner

class RunnerTests: XCTestCase {

  /// A grainy image, as a belt's surface, shifted by (dx, dy) pixels.
  private func texture(_ side: Int, dx: Int, dy: Int, seed: UInt64) -> [Float] {
    var rng = seed
    func rand() -> Float {
      rng = rng &* 6364136223846793005 &+ 1442695040888963407
      return Float(rng >> 33) / Float(1 << 31)
    }
    let big = (0..<(4 * side * side)).map { _ in rand() }
    var out = [Float](repeating: 0, count: side * side)
    for y in 0..<side {
      for x in 0..<side {
        var s: Float = 0
        for oy in 0..<3 {
          for ox in 0..<3 { s += big[(y + side / 2 - dy + oy) * side * 2 + (x + side / 2 - dx + ox)] }
        }
        out[y * side + x] = s / 9
      }
    }
    return out
  }

  func testPhaseCorrelationFindsTheBeltShiftWithItsSign() {
    let pc = PhaseCorrelator(side: 128)
    pc.removeStatic = false  // two pictures only, nothing to take out
    pc.ignoreBelow = 0
    XCTAssertNil(pc.shift(texture(128, dx: 0, dy: 0, seed: 7)))
    let r = pc.shift(texture(128, dx: 5, dy: -3, seed: 7))!
    XCTAssertEqual(r.dx, 5, accuracy: 0.05)
    XCTAssertEqual(r.dy, -3, accuracy: 0.05)
    XCTAssertGreaterThan(r.prominence, 10)
    // Unrelated pictures (a foot, a blur) give no clear peak.
    pc.reset()
    _ = pc.shift(texture(128, dx: 0, dy: 0, seed: 7))
    XCTAssertLessThan(pc.shift(texture(128, dx: 0, dy: 0, seed: 99))!.prominence, 2)
  }

  func testThePlaneIgnoresFeetAndTheyCountAsAboveTheBelt() {
    var points: [simd_double3] = []
    for i in 0..<400 {
      let x = Double(i % 20) * 0.02 - 0.2, y = Double(i / 20) * 0.02 - 0.2
      var p = simd_double3(x, y, 0.5 * y + 1.0)
      if i % 10 == 0 { p.z -= 0.15 }  // a foot, nearer the camera
      points.append(p)
    }
    let plane = BeltPlane.fit(points)!
    XCTAssertEqual(plane.normal.y / -plane.normal.z, 0.5, accuracy: 1e-6)
    XCTAssertGreaterThan(plane.height(of: simd_double3(0, 0, 0.85)), 0.1)
    XCTAssertEqual(plane.height(of: simd_double3(0, 0, 1)), 0, accuracy: 1e-9)
    let patch = BeltPatch(
      plane: plane, camera: PinholeCamera(fx: 1000, fy: 1000, cx: 960, cy: 720), u: 960, v: 720,
      size: 0.4)!
    XCTAssertEqual(patch.center.z, 1, accuracy: 1e-9)
    XCTAssertEqual(simd_dot(patch.axisU, plane.normal), 0, accuracy: 1e-9)
    XCTAssertEqual(simd_dot(patch.axisV, plane.normal), 0, accuracy: 1e-9)
  }

  /// The belt 1 m away as depth points, the share [covered] of them on a
  /// leg [lift] metres nearer the camera.
  private func beltPoints(covered: Double = 0, lift: Double = 0.3) -> [simd_double3] {
    (0..<400).map { i in
      let x = Double(i % 20) * 0.02 - 0.2, y = Double(i / 20) * 0.02 - 0.2
      let onLeg = Double(i) / 400 < covered
      return simd_double3(x, y, 0.5 * y + 1.0 - (onLeg ? lift + 0.2 * x : 0))
    }
  }

  func testALegFillingTheViewDoesNotMoveTheBeltAndCountsAsCovering() {
    let tracker = BeltPlaneTracker()
    let belt = tracker.update(beltPoints(), time: 0)!
    // A leg over 70 % of the view while a step lasts: the belt stays put,
    // so the foot stands above it.
    for i in 1...30 {
      let plane = tracker.update(beltPoints(covered: 0.7), time: Double(i) / 30)!
      XCTAssertTrue(plane.near(belt, distance: 1e-6, degrees: 0.01))
    }
    XCTAssertGreaterThan(tracker.plane!.height(of: beltPoints(covered: 0.7)[0]), 0.2)
    // A plane that holds for longer is the belt after the phone moved.
    let moved = (0..<400).map { beltPoints()[$0] + simd_double3(0, 0, 0.1) }
    for i in 0..<90 { _ = tracker.update(moved, time: 2 + Double(i) / 30) }
    XCTAssertEqual(tracker.plane!.height(of: moved[0]), 0, accuracy: 1e-6)
  }

  func testAFootSwingingThroughThePatchDoesNotChangeTheLapSpeed() {
    let e = BeltSpeedEstimator()
    _ = run(e, from: 0, seconds: 20, length: 3.2, speed: 2.0)
    // Half a second of a foot moving at 3.5 m/s with a clear peak.
    var r: BeltSpeedEstimator.Reading!
    for i in 0..<30 {
      r = e.add(
        BeltShift(
          time: 20 + Double(i) / 60, du: 0, dv: 3.5 / 60, elapsed: 1.0 / 60, prominence: 15,
          occluded: 0, rotation: 0))
      XCTAssertEqual(r.speed!, 2.0, accuracy: 0.05)
    }
    XCTAssertEqual(r.state, .lap)
    // Nor is the foot a pass of the label that makes a short revolution.
    let after = run(e, from: 20.5, seconds: 10, length: 3.2, speed: 2.0)
    XCTAssertTrue(after.allSatisfy { $0.speed.map { abs($0 - 2.0) < 0.1 } ?? true })
    XCTAssertEqual(after.last!.speed!, 2.0, accuracy: 0.05)
  }

  func testSpeedAndDistanceOnlyWhileTheBeltIsMeasured() {
    let estimator = BeltSpeedEstimator()
    var r: BeltSpeedEstimator.Reading!
    for i in 0..<120 {
      r = estimator.add(
        BeltShift(
          time: Double(i) / 60, du: 0, dv: 2.5 / 60, elapsed: 1.0 / 60, prominence: 6, occluded: 0,
          rotation: 0.05))
    }
    XCTAssertEqual(r.speed!, 2.5, accuracy: 1e-9)
    // From the fifth clear frame on, the first to make a speed.
    XCTAssertEqual(r.distance, 2.5 * 115 / 60, accuracy: 0.01)
    XCTAssertEqual(r.state, .tracking)
    // Feet over the patch: the last speed is held for up to three seconds,
    // then there is none, and that time counts as invalid.
    var heldSeen = false
    for i in 120..<480 {
      r = estimator.add(
        BeltShift(
          time: Double(i) / 60, du: 0, dv: 2.5 / 60, elapsed: 1.0 / 60, prominence: 6, occluded: 0.5,
          rotation: 0.05))
      if r.held {
        heldSeen = true
        XCTAssertEqual(r.speed!, 2.5, accuracy: 1e-9)
        XCTAssertEqual(r.state, .held)
      }
    }
    XCTAssertTrue(heldSeen)
    XCTAssertNil(r.speed)
    XCTAssertEqual(r.state, .trackingLost)
    XCTAssertGreaterThan(r.invalidSeconds, 1)
    let distance = r.distance
    // A belt standing still reads 0, not a speed from noise.
    estimator.reset()
    for i in 0..<60 {
      r = estimator.add(
        BeltShift(
          time: Double(i) / 60, du: 0.0001, dv: 0, elapsed: 1.0 / 60, prominence: 6, occluded: 0,
          rotation: 0))
    }
    XCTAssertEqual(r.speed, 0)
    XCTAssertGreaterThan(distance, 0)
  }

  func testAPlainBeltWithOneLabelIsMeasuredOnceARevolutionAndHeldBetween() {
    let estimator = BeltSpeedEstimator()
    var r: BeltSpeedEstimator.Reading!
    var lost = 0
    // 3 m belt at 2 m/s: the label is in the patch 0.2 s of every 1.5 s;
    // the rest of the belt shows no texture (no clear peak).
    for i in 0..<(60 * 12) {
      let t = Double(i) / 60
      let label = t.truncatingRemainder(dividingBy: 1.5) < 0.2
      r = estimator.add(
        BeltShift(
          time: t, du: 0, dv: label ? 2.0 / 60 : 0, elapsed: 1.0 / 60,
          prominence: label ? 8 : 1.1, occluded: 0, rotation: 0.05))
      if t > 3 && r.speed == nil { lost += 1 }
    }
    XCTAssertEqual(lost, 0)
    XCTAssertEqual(r.speed!, 2.0, accuracy: 1e-9)
    // About 2 m/s over the 12 s, less the start before the first label.
    XCTAssertEqual(r.distance, 2.0 * 12, accuracy: 2.5)
  }

  /// A belt [length] metres long at [speed] m/s whose label is in the
  /// patch 0.15 s a revolution; its measured speed is off by up to
  /// [noise] (a share); [hidden] passes are covered by a foot.
  private func run(
    _ e: BeltSpeedEstimator, from start: Double, seconds: Double, length: Double, speed: Double,
    noise: Double = 0.05, hidden: (Double) -> Bool = { _ in false }
  ) -> [BeltSpeedEstimator.Reading] {
    var rng: UInt64 = 1
    func jitter() -> Double {
      rng = rng &* 6364136223846793005 &+ 1442695040888963407
      return Double(rng >> 11) / Double(1 << 53) * 2 - 1
    }
    var out: [BeltSpeedEstimator.Reading] = []
    for i in 0..<Int(seconds * 60) {
      let t = start + Double(i) / 60
      let label = (speed * t).truncatingRemainder(dividingBy: length) < speed * 0.15 && !hidden(t)
      let measured = speed * (1 + noise * jitter())
      out.append(
        e.add(
          BeltShift(
            time: t, du: 0, dv: label ? measured / 60 : 0, elapsed: 1.0 / 60,
            prominence: label ? 8 : 1.1, occluded: 0, rotation: 0.05)))
    }
    return out
  }

  func testTheLabelIsALapMarker() {
    let e = BeltSpeedEstimator()
    let readings = run(e, from: 0, seconds: 40, length: 3.2, speed: 2.0)
    let last = readings.last!
    XCTAssertEqual(last.beltLength!, 3.2, accuracy: 0.1)
    XCTAssertEqual(last.speed!, 2.0, accuracy: 0.05)
    XCTAssertEqual(last.state, .lap)
    XCTAssertGreaterThan(last.laps, 15)
    XCTAssertEqual(last.distance, 80, accuracy: 4)
    // Once the length is known, the speed never drops out between passes.
    XCTAssertTrue(readings.dropFirst(60 * 12).allSatisfy { $0.speed != nil })
  }

  func testAHiddenPassDoesNotDoubleTheBeltOrHalveTheSpeed() {
    let e = BeltSpeedEstimator()
    _ = run(e, from: 0, seconds: 20, length: 3.2, speed: 2.0)
    // Every second pass covered by a foot for the next 20 s.
    let readings = run(
      e, from: 20, seconds: 20, length: 3.2, speed: 2.0,
      hidden: { Int(($0 * 2.0) / 3.2) % 2 == 0 })
    XCTAssertEqual(readings.last!.beltLength!, 3.2, accuracy: 0.1)
    XCTAssertEqual(readings.last!.speed!, 2.0, accuracy: 0.1)
  }

  func testASpeedChangeShowsAtTheNextPass() {
    let e = BeltSpeedEstimator()
    _ = run(e, from: 0, seconds: 20, length: 3.2, speed: 2.0)
    let faster = run(e, from: 20, seconds: 20, length: 3.2, speed: 3.0)
    XCTAssertEqual(faster.last!.speed!, 3.0, accuracy: 0.1)
    XCTAssertEqual(faster.last!.beltLength!, 3.2, accuracy: 0.1)
  }

  func testTheBeltLengthFollowsTheCalibration() {
    let e = BeltSpeedEstimator()
    _ = run(e, from: 0, seconds: 30, length: 3.2, speed: 2.0)
    e.scale = 1.1
    XCTAssertEqual(e.beltLength!, 3.2 * 1.1, accuracy: 0.11)
    // Kept when the distance is reset: the belt has not changed.
    e.reset()
    XCTAssertNotNil(e.beltLength)
  }

  func testWhatStaysPutInThePictureDoesNotReadAsAStandingBelt() {
    // A strong pattern fixed to the picture (the lamp's glare, the
    // sensor's noise) over the faint grain of a belt moving 3 px a frame.
    let side = 128
    var rng: UInt64 = 3
    func rand() -> Float {
      rng = rng &* 6364136223846793005 &+ 1442695040888963407
      return Float(rng >> 33) / Float(1 << 31)
    }
    let fixed = (0..<(side * side)).map { _ in rand() * 4 }
    let belt = (0..<(side * 8 * side)).map { _ in rand() }
    func frame(_ k: Int) -> [Float] {
      var out = [Float](repeating: 0, count: side * side)
      for y in 0..<side {
        for x in 0..<side { out[y * side + x] = fixed[y * side + x] + belt[y * side * 8 + x + 3 * k + 4] }
      }
      return out
    }
    func last(_ pc: PhaseCorrelator) -> (dx: Double, dy: Double, prominence: Double) {
      var result: (dx: Double, dy: Double, prominence: Double)?
      for k in 0..<40 { if let r = pc.shift(frame(k)) { result = r } }
      return result!
    }
    let plain = PhaseCorrelator(side: side)
    plain.removeStatic = false
    plain.ignoreBelow = 0
    XCTAssertEqual(last(plain).dx, 0, accuracy: 0.5)  // the old reading: standing still
    let moving = last(PhaseCorrelator(side: side))
    XCTAssertEqual(moving.dx, -3, accuracy: 0.05)
    XCTAssertEqual(moving.dy, 0, accuracy: 0.05)
    XCTAssertGreaterThan(moving.prominence, 10)
  }

  func testALampFlickeringOnTheBeltDoesNotReadAsAStandingBelt() {
    // A pattern fixed in the picture whose brightness steps every three
    // frames (a lamp's flicker against the exposure): the running mean
    // cannot take it out, and it leaves a peak at zero, as on the treadmill.
    let side = 128
    var rng: UInt64 = 5
    func rand() -> Float {
      rng = rng &* 6364136223846793005 &+ 1442695040888963407
      return Float(rng >> 33) / Float(1 << 31)
    }
    let fixed = (0..<(side * side)).map { _ in rand() * 4 }
    let belt = (0..<(side * 8 * side)).map { _ in rand() }
    func frame(_ k: Int) -> [Float] {
      let pulse: Float = (k / 3) % 2 == 0 ? 1.6 : 0.4
      var out = [Float](repeating: 0, count: side * side)
      for y in 0..<side {
        for x in 0..<side {
          out[y * side + x] = fixed[y * side + x] * pulse + belt[y * side * 8 + x + 3 * k + 4]
        }
      }
      return out
    }
    func shifts(_ pc: PhaseCorrelator) -> [Double] {
      (0..<40).compactMap { pc.shift(frame($0))?.dx }
    }
    let blind = PhaseCorrelator(side: side)
    blind.ignoreBelow = 0
    let old = shifts(blind)
    XCTAssertGreaterThan(old.filter { abs($0) < 0.5 }.count, old.count / 2)  // the treadmill's reading
    let now = shifts(PhaseCorrelator(side: side))
    XCTAssertTrue(now.allSatisfy { abs($0 + 3) < 0.1 })
  }
}
