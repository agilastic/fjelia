import AVFoundation
import Flutter

/// Reads short messages aloud (`spoken_splits.dart`), over the athlete's
/// music and with the phone locked. The audio session is held only while
/// something is said, so the music is loud again right after.
final class SpeechChannel: NSObject, AVSpeechSynthesizerDelegate {
  static let shared = SpeechChannel()
  private let voice = AVSpeechSynthesizer()

  func register(messenger: FlutterBinaryMessenger) {
    voice.delegate = self
    let channel = FlutterMethodChannel(name: "fjelia/speech", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "speak", let args = call.arguments as? [String: Any],
        let text = args["text"] as? String
      else {
        result(FlutterMethodNotImplemented)
        return
      }
      do {
        try self?.speak(
          text, language: args["language"] as? String, now: args["now"] as? Bool ?? false)
        result(nil)
      } catch {
        result(FlutterError(code: "speech", message: error.localizedDescription, details: nil))
      }
    }
  }

  /// With `now` it is said at once, in place of what is being read.
  private func speak(_ text: String, language: String?, now: Bool) throws {
    let session = AVAudioSession.sharedInstance()
    try session.setCategory(
      .playback, mode: .voicePrompt,
      options: [.duckOthers, .interruptSpokenAudioAndMixWithOthers])
    try session.setActive(true)
    let utterance = AVSpeechUtterance(string: text)
    utterance.voice = language.flatMap { AVSpeechSynthesisVoice(language: $0) }
    if now { voice.stopSpeaking(at: .immediate) }
    voice.speak(utterance)
  }

  private func finished() {
    guard !voice.isSpeaking else { return }
    try? AVAudioSession.sharedInstance().setActive(
      false, options: .notifyOthersOnDeactivation)
  }

  func speechSynthesizer(_ s: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
    DispatchQueue.main.async { self.finished() }
  }

  func speechSynthesizer(_ s: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
    DispatchQueue.main.async { self.finished() }
  }
}
