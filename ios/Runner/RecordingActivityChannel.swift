import ActivityKit
import Flutter
import Foundation

/// Shows the running recording on the Lock Screen (a Live Activity). Dart
/// sends the figures (`recording_live_activity.dart`); one activity at a time.
final class RecordingActivityChannel {
  private static var current: Activity<RecordingAttributes>?

  /// Without word from the app for this long, the time stops counting: the
  /// app is gone, and a clock running on would be wrong.
  private static let staleAfter: TimeInterval = 5 * 60

  static func register(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "fjelia/recording_activity", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "show":
        guard let args = call.arguments as? [String: Any] else {
          result(FlutterMethodNotImplemented)
          return
        }
        Task { @MainActor in result(await show(args)) }
      case "end":
        Task { @MainActor in
          await end()
          result(nil)
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  /// Starts or updates; false when iOS does not allow it (switched off in the
  /// settings, or started with the app not in front).
  @MainActor
  private static func show(_ args: [String: Any]) async -> Bool {
    guard ActivityAuthorizationInfo().areActivitiesEnabled else { return false }
    let elapsed = (args["elapsed"] as? NSNumber)?.doubleValue ?? 0
    let figures = (args["figures"] as? [[String: String]] ?? []).map {
      RecordingAttributes.Figure(label: $0["label"] ?? "", value: $0["value"] ?? "")
    }
    let content = ActivityContent(
      state: RecordingAttributes.ContentState(
        countsFrom: Date().addingTimeInterval(-elapsed),
        elapsed: elapsed,
        running: args["running"] as? Bool ?? false,
        status: args["status"] as? String ?? "",
        figures: figures),
      staleDate: Date().addingTimeInterval(staleAfter))
    if let current, current.activityState == .active || current.activityState == .stale {
      await current.update(content)
      return true
    }
    // The athlete swiped it away: it stays away for this recording.
    if current != nil { return false }
    do {
      current = try Activity.request(
        attributes: RecordingAttributes(
          name: args["name"] as? String ?? "Fjelia",
          symbol: args["symbol"] as? String ?? "figure.run"),
        content: content)
      return true
    } catch {
      NSLog("[Fjelia] live activity not started: \(error.localizedDescription)")
      return false
    }
  }

  /// Ends every one, also those an app that was killed left behind.
  @MainActor
  private static func end() async {
    current = nil
    for activity in Activity<RecordingAttributes>.activities {
      await activity.end(nil, dismissalPolicy: .immediate)
    }
  }
}
