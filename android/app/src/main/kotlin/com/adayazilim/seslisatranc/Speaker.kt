package com.adayazilim.seslisatranc

import android.content.Context
import android.media.AudioAttributes
import android.os.Handler
import android.os.Looper
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import satranc.Phrases
import java.util.Locale

/** Türkçe konuşur. Yalnız ana iş parçacığından kullanılır. */
class Speaker(context: Context, private val settings: Settings) {
    private val main = Handler(Looper.getMainLooper())
    private var isReady = false
    private var onReady: ((Boolean) -> Unit)? = null
    private var current = 0
    private var onDone: (() -> Unit)? = null

    private val tts = TextToSpeech(context.applicationContext) { status -> main.post { prepared(status) } }

    /** Telefonda Türkçe ses yoksa false ile çağrılır. */
    fun whenReady(done: (Boolean) -> Unit) {
        onReady = done
    }

    private fun prepared(status: Int) {
        isReady = status == TextToSpeech.SUCCESS &&
            tts.setLanguage(Locale.forLanguageTag("tr-TR")) >= TextToSpeech.LANG_AVAILABLE
        if (isReady) {
            // TalkBack açıkken de uygulama kendi sesiyle, medya ses düzeyinde konuşur.
            tts.setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                    .build(),
            )
            tts.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
                override fun onStart(id: String?) = Unit
                override fun onDone(id: String?) = ended(id)
                override fun onStop(id: String?, interrupted: Boolean) = ended(id)

                @Deprecated("Deprecated in Java")
                override fun onError(id: String?) = ended(id)
                override fun onError(id: String?, errorCode: Int) = ended(id)
            })
        }
        onReady?.invoke(isReady)
        onReady = null
    }

    /** Söz bitince ya da kesilince done bir kez çağrılır. */
    fun say(text: String, done: () -> Unit) {
        stop()
        current++
        onDone = done
        if (isReady) tts.setSpeechRate(settings.speed.rate)
        val isStarted = isReady &&
            tts.speak(Phrases.spoken(text), TextToSpeech.QUEUE_FLUSH, null, "$current") == TextToSpeech.SUCCESS
        if (isStarted) watch(current) else finish()
    }

    /** Telefon "bitti" bildirimini kaçırırsa uygulama konuşuyor sanılıp saat donmasın. */
    private fun watch(id: Int) {
        main.postDelayed({
            if (id == current && onDone != null) if (tts.isSpeaking) watch(id) else finish()
        }, 1500)
    }

    fun stop() {
        if (onDone == null) return
        if (isReady) tts.stop()
        finish()
    }

    fun shutdown() {
        onReady = null
        stop()
        tts.shutdown()
    }

    /** Bir öncekinin gecikmiş bildirimi yenisini bitirmesin. */
    private fun ended(id: String?) {
        main.post { if (id == "$current") finish() }
    }

    private fun finish() {
        val done = onDone
        onDone = null
        done?.invoke()
    }
}
