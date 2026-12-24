import ActivityKit
import SwiftUI
import WidgetKit

@main
struct FjeliaLiveBundle: WidgetBundle {
  var body: some Widget {
    RecordingLiveActivity()
  }
}

private let mint = Color(red: 0, green: 0.83, blue: 0.63)
private let amber = Color(red: 1, green: 0.77, blue: 0.24)

/// Time, pace and distance of the running recording on the Lock Screen and
/// in the Dynamic Island. Display only: a tap opens Fjelia.
struct RecordingLiveActivity: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: RecordingAttributes.self) { context in
      LockScreenView(context: context)
        .activityBackgroundTint(Color.black.opacity(0.75))
        .activitySystemActionForegroundColor(.white)
    } dynamicIsland: { context in
      DynamicIsland {
        DynamicIslandExpandedRegion(.leading) {
          Image(systemName: context.attributes.symbol)
            .foregroundStyle(stateColor(context.state))
            .font(.title2)
        }
        DynamicIslandExpandedRegion(.trailing) {
          Text(context.state.status)
            .font(.caption)
            .foregroundStyle(stateColor(context.state))
            .lineLimit(1)
        }
        DynamicIslandExpandedRegion(.center) {
          TimeText(state: context.state, stale: context.isStale)
            .font(.system(size: 30, weight: .heavy, design: .rounded))
        }
        DynamicIslandExpandedRegion(.bottom) {
          FiguresRow(figures: context.state.figures)
        }
      } compactLeading: {
        Image(systemName: context.attributes.symbol)
          .foregroundStyle(stateColor(context.state))
      } compactTrailing: {
        TimeText(state: context.state, stale: context.isStale)
          .font(.caption.weight(.semibold))
          .frame(maxWidth: 56)
      } minimal: {
        Image(systemName: context.attributes.symbol)
          .foregroundStyle(stateColor(context.state))
      }
      .keylineTint(mint)
    }
  }
}

private func stateColor(_ state: RecordingAttributes.ContentState) -> Color {
  state.running ? mint : amber
}

/// Counts by itself, so the app need not send every second. Without word from
/// the app for long (it was ended), the time last known stands instead.
private struct TimeText: View {
  let state: RecordingAttributes.ContentState
  let stale: Bool

  var body: some View {
    Group {
      if state.running && !stale {
        Text(state.countsFrom, style: .timer)
      } else {
        Text(clock(state.elapsed))
      }
    }
    .monospacedDigit()
    .multilineTextAlignment(.center)
    .lineLimit(1)
    .minimumScaleFactor(0.6)
  }

  private func clock(_ seconds: Double) -> String {
    let s = max(0, Int(seconds))
    return s >= 3600
      ? String(format: "%d:%02d:%02d", s / 3600, s / 60 % 60, s % 60)
      : String(format: "%d:%02d", s / 60, s % 60)
  }
}

private struct FiguresRow: View {
  let figures: [RecordingAttributes.Figure]

  var body: some View {
    HStack(alignment: .top) {
      ForEach(figures, id: \.self) { figure in
        VStack(spacing: 1) {
          Text(figure.value)
            .font(.system(size: 22, weight: .bold, design: .rounded))
            .monospacedDigit()
          Text(figure.label)
            .font(.caption2)
            .foregroundStyle(.white.opacity(0.65))
        }
        .lineLimit(1)
        .minimumScaleFactor(0.6)
        .frame(maxWidth: .infinity)
      }
    }
  }
}

private struct LockScreenView: View {
  let context: ActivityViewContext<RecordingAttributes>

  var body: some View {
    VStack(spacing: 8) {
      HStack {
        Image(systemName: context.attributes.symbol)
          .foregroundStyle(stateColor(context.state))
        Text(context.attributes.name)
          .font(.subheadline.weight(.semibold))
          .lineLimit(1)
        Spacer()
        Text(context.state.status)
          .font(.caption)
          .foregroundStyle(stateColor(context.state))
          .lineLimit(1)
      }
      TimeText(state: context.state, stale: context.isStale)
        .font(.system(size: 42, weight: .heavy, design: .rounded))
        .frame(maxWidth: .infinity)
      FiguresRow(figures: context.state.figures)
    }
    .foregroundStyle(.white)
    .padding(16)
  }
}
