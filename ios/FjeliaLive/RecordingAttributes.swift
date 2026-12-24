import ActivityKit
import Foundation

/// What the Lock Screen shows of a running recording. The app and the
/// extension both compile this file. The words come ready from Dart, in the
/// app's language.
struct RecordingAttributes: ActivityAttributes {
  struct Figure: Codable, Hashable {
    var label: String
    var value: String
  }

  struct ContentState: Codable, Hashable {
    /// While running, the time counts by itself from here.
    var countsFrom: Date
    /// The time so far, shown while it stands.
    var elapsed: Double
    var running: Bool
    var status: String
    var figures: [Figure]
  }

  var name: String
  var symbol: String
}
