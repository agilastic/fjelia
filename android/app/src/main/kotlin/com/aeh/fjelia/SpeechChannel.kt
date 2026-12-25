package com.aeh.fjelia

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.os.Handler
import android.os.Looper
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.util.Locale

/** Reads short messages aloud (spoken_splits.dart); music gets quieter meanwhile. */
class SpeechChannel(private val context: Context, messenger: BinaryMessenger) {
    private val main = Handler(Looper.getMainLooper())
    private val audio = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
    private val sound = AudioAttributes.Builder()
        .setUsage(AudioAttributes.USAGE_ASSISTANCE_NAVIGATION_GUIDANCE)
        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
        .build()
    private val focus = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
        .setAudioAttributes(sound)
        .build()
    private var tts: TextToSpeech? = null
    private var ready = false

    /** Said once the voice has started. */
    private var waiting: Pair<String, String>? = null

    init {
        MethodChannel(messenger, "fjelia/speech").setMethodCallHandler { call, result ->
            val text = call.argument<String>("text")
            if (call.method != "speak" || text == null) {
                result.notImplemented()
            } else {
                speak(
                    text,
                    call.argument<String>("language") ?: "en-GB",
                    call.argument<Boolean>("now") ?: false,
                )
                result.success(null)
            }
        }
    }

    /** With [now] it is said at once, in place of what is being read. */
    private fun speak(text: String, language: String, now: Boolean = false) {
        if (!ready) {
            waiting = text to language
            if (tts == null) start()
            return
        }
        val voice = tts ?: return
        voice.language = Locale.forLanguageTag(language)
        audio.requestAudioFocus(focus)
        if (voice.speak(text, if (now) TextToSpeech.QUEUE_FLUSH else TextToSpeech.QUEUE_ADD, null, "split") != TextToSpeech.SUCCESS) done()
    }

    private fun start() {
        tts = TextToSpeech(context) { status ->
            main.post {
                if (status == TextToSpeech.SUCCESS) {
                    ready = true
                    tts?.setAudioAttributes(sound)
                    tts?.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
                        override fun onStart(id: String?) {}
                        override fun onDone(id: String?) { main.post { done() } }
                        @Deprecated("Deprecated in Java")
                        override fun onError(id: String?) { main.post { done() } }
                    })
                    waiting?.let { speak(it.first, it.second) }
                } else {
                    // No voice installed: tried again with the next message.
                    tts?.shutdown()
                    tts = null
                }
                waiting = null
            }
        }
    }

    private fun done() {
        if (tts?.isSpeaking != true) audio.abandonAudioFocusRequest(focus)
    }
}
