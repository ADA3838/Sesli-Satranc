package com.adayazilim.seslisatranc

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import satranc.ClockEvent
import satranc.EngineException
import satranc.FinishedGame
import satranc.Game
import satranc.GameArchive
import satranc.Move
import satranc.Position
import satranc.Reply
import satranc.SideChoice
import satranc.StockfishProcess
import satranc.Turkish
import java.io.File
import java.io.IOException
import java.util.UUID
import java.util.concurrent.CountDownLatch
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

/** Konuşmanın sırası: dinle, oyuna sor, söyle. Ekran işleri ana iş parçacığında, oyun kendi iş parçacığındadır. */
class AppModel(
    private val context: Context,
    private val settings: Settings,
    private val store: Store,
    private val archive: GameArchive,
    engineCommand: List<String> = bundledStockfish(context),
) {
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
    /** Son hamleden sonra yazıda duran bilgiler: puan, en iyi hamleler, açılış. */
    var details = emptyList<String>()
        private set
    var isAnalysis = false
        private set

    /** Yanıtın altında, sorunu çözen ekranı açan düğme. */
    enum class Help { SUBSCRIPTION, MICROPHONE }

    var help: Help? = null
        private set

    /** "Sen 9:32, rakip 10:00"; süresiz oyunda boş. */
    var clock = ""
        private set

    /** Yeni oyun ekranındaki seçimler, en son nasıl seçildiyse. Sesle seçilenler de buraya yazılır. */
    var choices: Choices
        get() = Choices.load(settings.file)
        private set(value) = value.save(settings.file)

    private val main = Handler(Looper.getMainLooper())
    private val worker = Executors.newSingleThreadScheduledExecutor()
    private val tones = Tones(settings)
    private val speaker = Speaker(context, settings)
    private val listener = Listener(context, tones)
    private val engine = StockfishProcess(engineCommand)
    private val game = Game(engine, choices.level).also { it.preferences = choices.preferences }
    private var hasVoice = false
    private var isVoiceKnown = false
    private var hasBegun = false

    /** Uygulama soru sordu; "dört" gibi tek başına bir sayı yanıt sayılır. */
    private var isAsking = false

    /** Rakibin hamlesi söylendi, ek bilgiler okunuyor: oyuncunun süresi işler. */
    @Volatile
    private var isReadingDetails = false
    private var isHushed = false

    init {
        game.announce = ::announce
        speaker.whenReady { ready ->
            hasVoice = ready
            isVoiceKnown = true
            welcomeIfReady()
        }
        // Bir turda hata çıkarsa sonraki turlar, yani saat durmasın.
        worker.scheduleWithFixedDelay({ runCatching(::tick) }, 500, 500, TimeUnit.MILLISECONDS)
    }

    private var isWelcomed = false

    /** Tanıtım bitti ve oyun ekranı önde: ses ve abonelik durumu belli olunca ilk söz söylenir. */
    fun begin() {
        if (hasBegun) return
        hasBegun = true
        welcomeIfReady()
        // Mağaza yanıt vermezse kişi bekletilmez, en son bilinen durum geçerlidir.
        main.postDelayed({ welcome() }, 4000)
    }

    /** Abonelik durumu öğrenildi ya da değişti. */
    fun storeChanged() {
        val wasClosed = !game.canStart
        game.canStart = canStart
        if (!isWelcomed) return welcomeIfReady()
        // Abonelik ekranından dönen kişi hemen oynamaya başlayabilsin.
        if (wasClosed && game.canStart && help == Help.SUBSCRIPTION && state == State.IDLE) ask { game.welcome() }
    }

    private val canStart
        get() = when (store.state) {
            Store.State.ACTIVE -> true
            Store.State.NONE -> false
            Store.State.UNKNOWN -> settings.wasSubscribed
        }

    private fun welcomeIfReady() {
        if (hasBegun && isVoiceKnown && store.state != Store.State.UNKNOWN) welcome()
    }

    private fun welcome() {
        if (isWelcomed) return
        isWelcomed = true
        game.canStart = canStart
        val saved = settings.savedGame
        ask {
            try {
                engine.start()
                game.welcome(saved)
            } catch (_: EngineException) {
                null
            }
        }
    }

    /** Büyük düğme ve TalkBack'te iki parmakla çift dokunma. Mikrofon yalnız böyle açılır, kendisi kapanır. */
    fun talk() {
        when (state) {
            State.THINKING -> return
            State.LISTENING -> listener.finish()
            State.IDLE, State.SPEAKING -> {
                hush()
                change(State.LISTENING)
                val position = position
                val isAsking = isAsking
                listener.listen(Turkish.expectedPhrases(position), { Turkish.pauseBeforeClosing(it, position, isAsking) }, ::received)
            }
        }
    }

    private fun received(result: Heard) {
        when (result) {
            is Heard.Failed -> {
                help = if (result.message == Listener.NO_PERMISSION) Help.MICROPHONE else null
                tell(result.message)
            }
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
        hush()
        heard = text
        val preferences = choices.preferences
        ask {
            game.preferences = preferences
            game.handle(listOf(text))
        }
    }

    /** Yeni oyun ekranından. Seçilenler sesle söylenmiş gibi oyuna gönderilir. */
    fun newGame(new: Choices) {
        choices = new
        val side = when (new.side) {
            SideChoice.WHITE -> "beyaz"
            SideChoice.BLACK -> "siyah"
            SideChoice.RANDOM -> "rastgele"
        }
        val clock = if (new.minutes == 0) "süresiz" else "${new.minutes} dakika artı ${new.increment} saniye"
        send("yeni oyun, seviye ${new.level}, $side, $clock")
    }

    /** Konuşmayı keser; kesilen sözün ek bilgileri de okunmaz. */
    private fun hush() {
        isReadingDetails = false
        isHushed = true
        speaker.stop()
        isHushed = false
    }

    /** Mikrofon izni verilmedi. */
    fun microphoneRefused() {
        help = Help.MICROPHONE
        tell(Listener.NO_PERMISSION)
    }

    /** Uygulama öne geldi. Bilgi seçimleri Ayarlar ekranında değişmiş olabilir. */
    fun resume() {
        tones.claimMediaButton()
        val preferences = choices.preferences
        worker.execute { game.preferences = preferences }
    }

    /** Uygulama arkaya geçti: dinleme ve konuşma kesilir, oyun durduğu yerde bekler. */
    fun pause() {
        if (state == State.LISTENING) {
            listener.cancel()
            change(State.IDLE)
        }
        hush()
        keep()
    }

    /** Yarım oyunu saklar; uygulama kapatılsa da bir sonraki açılışta sürer. */
    private fun keep() {
        if (isWelcomed) worker.execute { settings.savedGame = game.saved() }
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

    /** Süren oyunun Oyunlarım'daki kimliği; geri alınıp yeniden bitirilirse aynı kayıt yenilenir. */
    private var savedAs: String? = null

    /** Kişi istediyse biten oyunu saklar; söylenecek sözü döndürür. */
    private fun save(finished: FinishedGame): String? {
        if (!choices.savesGame) return null
        val id = savedAs ?: UUID.randomUUID().toString()
        return try {
            val number = archive.save(finished.copy(id = id))
            savedAs = id
            "Oyunlarım'a Oyun $number olarak kaydedildi."
        } catch (_: IOException) {
            "Oyun kaydedilemedi, telefonda yer kalmamış olabilir."
        }
    }

    private fun deliver(reply: Reply) {
        position = reply.position
        lastMove = reply.lastMove
        isAnalysis = reply.isAnalysis
        isAsking = reply.isQuestion
        help = if (reply.needsSubscription) Help.SUBSCRIPTION else null
        keep()
        details = reply.shownDetails
        val started = reply.started
        val new = if (started == null) choices.copy(level = reply.level) else choices.copy(
            side = started.side, level = started.level,
            minutes = started.clock?.minutes ?: 0, increment = started.clock?.increment ?: 0,
        )
        if (new != choices) choices = new
        if (started != null) savedAs = null
        val kept = reply.finished?.let(::save)
        if (reply.isUnclear) {
            // Söz anlaşılmadı: konuşmadan, kısa bir ses ve titreşimle.
            buzz()
            tones.playUnclear()
            change(State.IDLE)
        } else {
            // Ücret ve deneme süresi, düğmeye dokunmadan önce burada da söylenir.
            val cost = (store.offer?.sentence ?: "Ücretini abonelik ekranında görebilirsin.").takeIf { reply.needsSubscription }
            tell(listOfNotNull(reply.text, cost, kept).joinToString(" "), reply.spokenDetails)
        }
    }

    private fun tell(text: String, details: List<String> = emptyList()) {
        answer = text
        change(State.SPEAKING)
        isReadingDetails = false
        val more = details.joinToString(" ")
        // TalkBack araya giren ikinci duyuruda ilkini kesebilir: ses yoksa tek seferde verilir.
        if (!hasVoice) onSilentText("$text $more".trim())
        fun finish() {
            if (state != State.SPEAKING) return
            isReadingDetails = false
            change(State.IDLE)
        }
        speaker.say(text) {
            if (more.isEmpty() || state != State.SPEAKING || isHushed) {
                finish()
            } else {
                isReadingDetails = true
                speaker.say(more, ::finish)
            }
        }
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
        // Stockfish düşünürken ve hamlesi söylenirken oyuncunun süresi işlemez.
        if (state == State.IDLE || state == State.LISTENING || isReadingDetails) game.startClock()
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
        if (!settings.hasVibration) return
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
