package tr.deneme.seslisatranc

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import satranc.ClockEvent
import satranc.EngineException
import satranc.Game
import satranc.Move
import satranc.Position
import satranc.Reply
import satranc.StockfishProcess
import satranc.Turkish
import java.io.File
import java.util.concurrent.CountDownLatch
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

/** Konuşmanın sırası: dinle, oyuna sor, söyle. Ekran işleri ana iş parçacığında, oyun kendi iş parçacığındadır. */
class AppModel(private val context: Context, engineCommand: List<String> = bundledStockfish(context)) {
    enum class State { IDLE, LISTENING, THINKING, SPEAKING }

    /** Ekran burada yenilenir. */
    var onChange: () -> Unit = {}

    /** Telefonda Türkçe ses yoksa sözü TalkBack okusun diye. */
    var onSilentText: (String) -> Unit = {}

    @Volatile
    var state = State.THINKING
        private set
    var heard = ""
        private set
    var answer = "Stockfish hazırlanıyor."
        private set
    var position = Position.START
        private set
    var lastMove: Move? = null
        private set
    var isAnalysis = false
        private set

    /** "Sen 9:32, rakip 10:00"; süresiz oyunda boş. */
    var clock = ""
        private set

    /** Kişinin en son seçtiği seviye. */
    var level: Int
        get() = settings.getInt("level", 1)
        private set(value) = settings.edit().putInt("level", value).apply()

    private val settings = context.getSharedPreferences("ayarlar", Context.MODE_PRIVATE)
    private val main = Handler(Looper.getMainLooper())
    private val worker = Executors.newSingleThreadScheduledExecutor()
    private val tones = Tones()
    private val speaker = Speaker(context)
    private val listener = Listener(context, tones)
    private val engine = StockfishProcess(engineCommand)
    private val game = Game(engine, level)
    private var hasVoice = false

    /** Uygulama soru sordu; "dört" gibi tek başına bir sayı yanıt sayılır. */
    private var isAsking = false

    init {
        game.announce = ::announce
        speaker.whenReady { ready ->
            hasVoice = ready
            prepare()
        }
        worker.scheduleWithFixedDelay(::tick, 500, 500, TimeUnit.MILLISECONDS)
    }

    private fun prepare() = ask {
        try {
            engine.start()
            game.welcome()
        } catch (_: EngineException) {
            null
        }
    }

    /** Büyük düğme ve TalkBack'te iki parmakla çift dokunma. Mikrofon yalnız böyle açılır, kendisi kapanır. */
    fun talk() {
        when (state) {
            State.THINKING -> return
            State.LISTENING -> listener.finish()
            State.IDLE, State.SPEAKING -> {
                speaker.stop()
                change(State.LISTENING)
                val position = position
                val isAsking = isAsking
                listener.listen({ Turkish.pauseBeforeClosing(it, position, isAsking) }, ::received)
            }
        }
    }

    private fun received(result: Heard) {
        when (result) {
            is Heard.Failed -> tell(result.message)
            is Heard.Words -> {
                // Bir şey söylenmediyse uygulama da bir şey söylemez.
                val first = result.texts.firstOrNull() ?: return change(State.IDLE)
                heard = first
                ask { game.handle(result.texts, result.at) }
            }
        }
    }

    /** Düğmeler ve yazı kutusu için. */
    fun send(text: String) {
        if (text.isBlank() || state == State.THINKING || state == State.LISTENING) return
        speaker.stop()
        heard = text
        ask { game.handle(listOf(text)) }
    }

    /** Mikrofon izni verilmedi. */
    fun microphoneRefused() = tell(Listener.NO_PERMISSION)

    /** Uygulama öne geldi. */
    fun resume() = tones.claimMediaButton()

    /** Uygulama arkaya geçti: dinleme ve konuşma kesilir, oyun durduğu yerde bekler. */
    fun pause() {
        if (state == State.LISTENING) {
            listener.cancel()
            change(State.IDLE)
        }
        speaker.stop()
    }

    fun close() {
        listener.cancel()
        speaker.shutdown()
        tones.release()
        main.removeCallbacksAndMessages(null)
        worker.shutdownNow()
        engine.close()
    }

    /** Oyunu kendi iş parçacığında çalıştırır, yanıtını söyler; null: Stockfish açılamadı. */
    private fun ask(question: () -> Reply?) {
        change(State.THINKING)
        worker.execute {
            val answer = runCatching(question)
            main.post {
                val reply = answer.getOrNull()
                when {
                    reply != null -> deliver(reply)
                    answer.isSuccess -> tell("Stockfish açılamadı. Uygulamayı kapatıp yeniden aç.")
                    // Beklenmeyen bir hata uygulamayı "Düşünüyorum"da bırakmasın.
                    else -> tell("Bir sorun çıktı. Yeniden söyle ya da yeni oyun de.")
                }
            }
        }
    }

    private fun deliver(reply: Reply) {
        position = reply.position
        lastMove = reply.lastMove
        isAnalysis = reply.isAnalysis
        isAsking = reply.isQuestion
        level = reply.level
        if (reply.isUnclear) {
            // Söz anlaşılmadı: konuşmadan, kısa bir ses ve titreşimle.
            buzz()
            tones.playUnclear()
            change(State.IDLE)
        } else {
            tell(reply.text)
        }
    }

    private fun tell(text: String) {
        answer = text
        change(State.SPEAKING)
        if (!hasVoice) onSilentText(text)
        speaker.say(text) { if (state == State.SPEAKING) change(State.IDLE) }
    }

    /** Oyun iş parçacığından çağrılır, söz bitene kadar bekler. */
    private fun announce(text: String) {
        val done = CountDownLatch(1)
        main.post {
            answer = text
            onChange()
            if (!hasVoice) onSilentText(text)
            speaker.say(text) { done.countDown() }
        }
        done.await(10, TimeUnit.SECONDS)
    }

    private fun change(new: State) {
        state = new
        onChange()
    }

    /** Süreyi gösterir, azalınca ve bitince haber verir. Oyun iş parçacığındadır: Stockfish düşünürken bekler. */
    private fun tick() {
        // Uygulama konuşurken ya da düşünürken oyuncunun süresi işlemez.
        if (state == State.IDLE || state == State.LISTENING) game.startClock()
        val event = game.tick()
        val text = game.clockTimes()?.let { (player, engine) -> "Sen ${short(player)}, rakip ${short(engine)}" } ?: ""
        main.post {
            if (text != clock) {
                clock = text
                onChange()
            }
            when (event) {
                // Dinlerken konuşulursa mikrofon uygulamanın sesini duyar; titreşimle yetinilir.
                is ClockEvent.Warning -> if (state == State.IDLE) tell(event.text) else buzz()
                is ClockEvent.Flag -> {
                    listener.cancel()
                    deliver(event.reply)
                }
                null -> Unit
            }
        }
    }

    private fun short(seconds: Double): String = "%d:%02d".format(seconds.toInt() / 60, seconds.toInt() % 60)

    private fun buzz() {
        @Suppress("DEPRECATION") // Yenisi Android 12 ister.
        val vibrator = context.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
        vibrator.vibrate(VibrationEffect.createOneShot(120, VibrationEffect.DEFAULT_AMPLITUDE))
    }

    companion object {
        /** Kurulurken telefona açılan Stockfish programı. */
        fun bundledStockfish(context: Context): List<String> =
            listOf(File(context.applicationInfo.nativeLibraryDir, "libstockfish.so").path)
    }
}
