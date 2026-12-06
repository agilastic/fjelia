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
}
