package com.openvts.app

import android.content.Context
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import java.util.Locale

/** One utterance at a time. Completion, cancellation and errors all release the microphone gate. */
internal class FleetVoicePlayback(private val context: Context) {
    private val main = Handler(Looper.getMainLooper())
    private var engine: TextToSpeech? = null
    private var ready = false
    private var sequence = 0L
    private var request: Request? = null
    private val timeout = Runnable { cancel() }
    val active get() = request != null

    private class Request(
        val id: String,
        val text: String,
        val locale: Locale,
        val complete: (Boolean) -> Unit
    )

    fun play(text: String, locale: String, complete: (Boolean) -> Unit) {
        if (text.isBlank() || text.length > TextToSpeech.getMaxSpeechInputLength()) {
            complete(false)
            return
        }
        request = Request(
            (++sequence).toString(), text, Locale.forLanguageTag(locale.replace('_', '-')), complete
        )
        main.postDelayed(timeout, 15000)
        if (ready) {
            speak()
        } else if (engine == null) {
            engine = TextToSpeech(context) { status ->
                main.post {
                    if (engine == null) return@post
                    if (status == TextToSpeech.SUCCESS) {
                        ready = true
                        speak()
                    } else {
                        engine?.shutdown()
                        engine = null
                        finish(false)
                    }
                }
            }
        }
    }

    private fun speak() {
        val tts = engine ?: return
        val task = request ?: return
        try {
            // setLanguage can select a network voice. Choose an installed embedded voice explicitly.
            val voice = tts.voices.orEmpty().asSequence()
                .filter { !it.isNetworkConnectionRequired }
                .filter { TextToSpeech.Engine.KEY_FEATURE_NOT_INSTALLED !in it.features.orEmpty() }
                // An unrelated voice can report success while skipping the
                // entire utterance if it cannot read the requested script.
                .filter { it.locale.language == task.locale.language }
                .maxByOrNull {
                    when {
                        it.locale == task.locale -> 2
                        it.locale == Locale.getDefault() -> 1
                        else -> 0
                    }
                }
            if (voice == null || tts.setVoice(voice) != TextToSpeech.SUCCESS) {
                finish(false)
                return
            }
            val params = Bundle()
            tts.setOnUtteranceProgressListener(listener(task.id))
            main.removeCallbacks(timeout)
            main.postDelayed(timeout, 15000L + task.text.length * 250L)
            if (tts.speak(task.text, TextToSpeech.QUEUE_FLUSH, params, task.id) != TextToSpeech.SUCCESS) {
                finish(false)
            }
        } catch (_: RuntimeException) {
            finish(false)
        }
    }

    private fun listener(id: String) = object : UtteranceProgressListener() {
        override fun onStart(utteranceId: String) {}

        override fun onDone(utteranceId: String) {
            if (utteranceId != id) return
            main.post { if (request?.id == id) finish(true) }
        }

        @Deprecated("Required by UtteranceProgressListener")
        override fun onError(utteranceId: String) {
            if (utteranceId == id) main.post { if (request?.id == id) finish(false) }
        }

        override fun onStop(utteranceId: String, interrupted: Boolean) {
            if (utteranceId == id) main.post { if (request?.id == id) finish(false) }
        }
    }

    private fun finish(ok: Boolean) {
        main.removeCallbacks(timeout)
        val task = request ?: return
        request = null
        task.complete(ok)
    }

    fun cancel() {
        if (active) {
            engine?.stop()
            finish(false)
        }
    }

    fun close() {
        cancel()
        engine?.shutdown()
        engine = null
        ready = false
    }
}
