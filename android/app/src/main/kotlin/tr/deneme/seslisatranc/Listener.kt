package tr.deneme.seslisatranc

import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.speech.RecognitionListener
import android.speech.RecognizerIntent
import android.speech.SpeechRecognizer
import satranc.nowSeconds

sealed interface Heard {
    /** Olası yazımlar, en olasısı başta; bir şey duyulmadıysa boş. at: kişinin son duyulduğu an. */
    data class Words(val texts: List<String>, val at: Double) : Heard
    data class Failed(val message: String) : Heard
}

/** Türkçe dinler. Yalnız ana iş parçacığından kullanılır. */
class Listener(private val context: Context, private val tones: Tones) {
    private val main = Handler(Looper.getMainLooper())
    private var session: Session? = null

    /**
     * Mikrofonu açar, kişi susunca kendisi kapatır. pause: duyulan söze göre beklenecek sessizlik, saniye.
     * expected: beklenen sözler. done bir kez çağrılır; cancel edilirse hiç çağrılmaz.
     */
    fun listen(expected: List<String>, pause: (String) -> Double, done: (Heard) -> Unit) {
        cancel()
        if (!SpeechRecognizer.isRecognitionAvailable(context)) {
            done(Heard.Failed("Bu telefonda konuşma tanıma yok. Google uygulamasını yükleyip yeniden dene."))
            return
        }
        val new = Session(expected, pause, done)
        session = new
        new.open()
    }

    /** Kişi beklemeden kapatmak istedi: o ana kadar duyulan kullanılır. */
    fun finish() {
        session?.close()
    }

    fun cancel() {
        session?.end()
    }

    private inner class Session(
        private val expected: List<String>,
        private val pause: (String) -> Double,
        private val done: (Heard) -> Unit,
    ) : RecognitionListener {
        private var recognizer: SpeechRecognizer? = null
        private var heard = emptyList<String>()
        private var heardAt = nowSeconds()
        private var isOpen = true
        private var hasRetried = false
        private val closeWhenSilent = Runnable { close() }
        private val useWhatWasHeard = Runnable { finish(Heard.Words(heard, heardAt)) }

        private val isCurrent get() = session === this

        fun open() {
            if (!isCurrent) return
            val intent = Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH)
                .putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM)
                .putExtra(RecognizerIntent.EXTRA_LANGUAGE, "tr-TR")
                .putExtra(RecognizerIntent.EXTRA_MAX_RESULTS, 5)
                .putExtra(RecognizerIntent.EXTRA_PARTIAL_RESULTS, true)
            if (Build.VERSION.SDK_INT >= 33) {
                intent.putStringArrayListExtra(
                    RecognizerIntent.EXTRA_BIASING_STRINGS, ArrayList(expected),
                )
            }
            recognizer = SpeechRecognizer.createSpeechRecognizer(context).also {
                it.setRecognitionListener(this)
                it.startListening(intent)
            }
            // Hiçbir şey söylenmezse; tanıma hiç yanıt vermezse de burada biter.
            closeAfter(7.0)
        }

        private fun closeAfter(seconds: Double) {
            main.removeCallbacks(closeWhenSilent)
            main.postDelayed(closeWhenSilent, (seconds * 1000).toLong())
        }

        /** Mikrofonu kapatır, son ve en doğru sonucu bekler; gecikirse eldekini kullanır. */
        fun close() {
            if (!isCurrent || !isOpen) return
            recognizer?.stopListening()
            closed()
        }

        private fun closed() {
            if (!isOpen) return
            isOpen = false
            main.removeCallbacks(closeWhenSilent)
            tones.playClosed()
            val isUnderstood = heard.isNotEmpty() && pause(heard[0]) < 1
            main.postDelayed(useWhatWasHeard, if (isUnderstood) 500 else 2500)
        }

        private fun finish(result: Heard) {
            if (!isCurrent) return
            // Kendiliğinden biten dinlemede de kapanma sesi duyulsun.
            if (isOpen && result is Heard.Words) tones.playClosed()
            end()
            done(result)
        }

        fun end() {
            if (!isCurrent) return
            session = null
            main.removeCallbacks(closeWhenSilent)
            main.removeCallbacks(useWhatWasHeard)
            release()
        }

        private fun release() {
            recognizer?.destroy()
            recognizer = null
        }

        private fun texts(results: Bundle?): List<String> =
            results?.getStringArrayList(SpeechRecognizer.RESULTS_RECOGNITION).orEmpty().filter { it.isNotBlank() }

        /** İşaret mikrofon açılınca verilir: ondan önce verilseydi ilk söz, çoğu kez "at", kaçardı. */
        override fun onReadyForSpeech(params: Bundle?) {
            if (isCurrent && isOpen) tones.playOpened()
        }

        override fun onBeginningOfSpeech() {
            if (isCurrent && isOpen) closeAfter(7.0)
        }

        override fun onRmsChanged(rmsdB: Float) = Unit
        override fun onBufferReceived(buffer: ByteArray?) = Unit
        override fun onEvent(eventType: Int, params: Bundle?) = Unit

        override fun onEndOfSpeech() {
            if (isCurrent) closed()
        }

        override fun onPartialResults(partialResults: Bundle?) {
            val texts = texts(partialResults)
            if (!isCurrent || texts.isEmpty() || texts == heard) return
            heard = texts
            heardAt = nowSeconds()
            if (isOpen) closeAfter(pause(texts[0]))
        }

        override fun onResults(results: Bundle?) {
            val texts = texts(results)
            if (isOpen && texts.isNotEmpty() && texts != heard) heardAt = nowSeconds()
            finish(Heard.Words(texts.ifEmpty { heard }, heardAt))
        }

        override fun onError(error: Int) {
            if (!isCurrent) return
            when {
                error == SpeechRecognizer.ERROR_INSUFFICIENT_PERMISSIONS -> finish(Heard.Failed(NO_PERMISSION))
                heard.isNotEmpty() || error == SpeechRecognizer.ERROR_NO_MATCH ||
                    error == SpeechRecognizer.ERROR_SPEECH_TIMEOUT -> finish(Heard.Words(heard, heardAt))
                (error == SpeechRecognizer.ERROR_RECOGNIZER_BUSY || error == SpeechRecognizer.ERROR_CLIENT) &&
                    !hasRetried && isOpen -> {
                    // Bir önceki dinleme henüz bırakılmamış olabilir.
                    hasRetried = true
                    release()
                    main.postDelayed({ open() }, 400)
                }
                error == SpeechRecognizer.ERROR_NETWORK || error == SpeechRecognizer.ERROR_NETWORK_TIMEOUT ->
                    finish(Heard.Failed("Ses tanıma internete ulaşamadı. İnterneti aç ya da telefona çevrimdışı Türkçe ses tanımayı indir."))
                // Sayılar: ERROR_LANGUAGE_NOT_SUPPORTED ve ERROR_LANGUAGE_UNAVAILABLE, Android 12'den beri var.
                error == 12 || error == 13 ->
                    finish(Heard.Failed("Telefonun ses tanıması Türkçeyi bulamadı. Ayarlardan Türkçe ses tanımayı indir."))
                else -> finish(Heard.Failed("Şu an dinleyemiyorum. Biraz sonra yeniden dene."))
            }
        }
    }

    companion object {
        const val NO_PERMISSION =
            "Mikrofon izni gerekiyor. Telefonun ayarlarında, Uygulamalar, Sesli Satranç, İzinler bölümünden verebilirsin."
    }
}
