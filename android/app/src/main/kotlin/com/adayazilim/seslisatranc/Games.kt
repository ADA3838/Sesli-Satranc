package com.adayazilim.seslisatranc

import android.Manifest
import android.app.Activity
import android.app.AlertDialog
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Handler
import android.os.Looper
import android.view.View
import android.widget.TextView
import satranc.Analyst
import satranc.Replay
import satranc.ReplayCommand
import satranc.StockfishProcess
import java.util.concurrent.Executors

/** Saklanan oyunlar; yalnız sıra numaralarıyla. */
class GamesActivity : Page() {
    private var shown = emptyList<String>()

    override fun build() {
        val games = app.archive.games
        shown = games.map { it.id }
        title("Oyunlarım")
        if (games.isEmpty()) {
            paragraph("Henüz kaydedilmiş oyunun yok. Yeni oyun ekranında Biten oyunu kaydet seçiliyse oyun bitince buraya eklenir.")
        }
        games.forEachIndexed { i, game -> button("Oyun ${i + 1}") { ReplayActivity.open(this, game.id) } }
        backButton()
    }

    /** Oyun silinip dönüldüyse numaralar yenilenir. */
    override fun onStart() {
        super.onStart()
        if (shown != app.archive.games.map { it.id }) fill()
    }
}

/**
 * Saklanan oyunu dinletir: baştan sona ya da düğmeyle ve sesle hamle hamle. Kişi hamleleri kendi tahtasında yaparken
 * süre sınırı olmadan bekler. ANALYSIS verilirse her hamlenin puanı ve oyuncunun yanlışları da söylenir.
 */
class ReplayActivity : Page() {
    private enum class Mode { STILL, PLAYING, LISTENING }

    private val speaker by lazy { Speaker(this, app.settings) }
    private val tones by lazy { Tones(app.settings) }
    private val listener by lazy { Listener(this, tones) }
    private val main = Handler(Looper.getMainLooper())
    private val worker = Executors.newSingleThreadExecutor()
    private val id get() = intent.getStringExtra(ID)
    private var engine: StockfishProcess? = null
    private var analyst: Analyst? = null
    private lateinit var replay: Replay
    private lateinit var text: TextView
    private lateinit var board: BoardView
    private lateinit var stop: View
    /** Dinleme sürerken gizlenir: TalkBack "Sıradaki hamle" diye okursa uygulama bunu kişinin sözü sanırdı. */
    private var hiddenWhileListening = emptyList<View>()
    private var mode = Mode.STILL

    /** Her yeni istekte artar; geciken puan ya da söz sonu eskiyse sayılmaz. */
    private var turn = 0

    override fun build() {
        val at = app.archive.games.indexOfFirst { it.id == id }
        if (at < 0) return finish()
        val game = app.archive.games[at]
        val isAnalysis = intent.getBooleanExtra(ANALYSIS, false)
        if (isAnalysis) analyst = Analyst(createEngine(this).also { engine = it }, game)
        replay = Replay(game)
        column.keepScreenOn = true
        title(if (isAnalysis) "Oyun ${at + 1} analizi" else "Oyun ${at + 1}")
        text = paragraph(replay.text).apply { textSize = 22f }
        val hint = paragraph(if (isAnalysis) "${Texts.replayHint} ${Texts.analysisHint}" else Texts.replayHint)
        button("Sesle ilerle", ::startListening)
        stop = button("Durdur") {
            halt()
            render()
        }
        hiddenWhileListening = listOfNotNull(
            hint,
            button("Tüm hamleleri dinle", ::play),
            button("Sıradaki hamle") { step(replay.number + 1) },
            button("Önceki hamle") { step(replay.number - 1) },
            button("Başa dön") { step(0) },
            if (isAnalysis) null else button("Analiz et") { open(this, game.id, isAnalysis = true) },
        )
        board = add(BoardView(this))
        if (!isAnalysis) hiddenWhileListening += button("Oyunu sil") { askToDelete(at + 1) }
        backButton()
        render()
    }

    private fun render() {
        stop.visibility = if (mode == Mode.STILL) View.GONE else View.VISIBLE
        hiddenWhileListening.forEach { it.visibility = if (mode == Mode.LISTENING) View.GONE else View.VISIBLE }
        board.show(replay.position, replay.lastMove)
    }

    /** Süren konuşma, dinleme ve bekleyen puan bırakılır. */
    private fun halt() {
        turn++
        mode = Mode.STILL
        main.removeCallbacksAndMessages(null)
        listener.cancel()
        speaker.stop()
    }

    private fun step(to: Int) {
        halt()
        go(to)
    }

    private fun play() {
        halt()
        mode = Mode.PLAYING
        go(1)
    }

    /** Konumu gösterir ve söyler; analizde önce puanlar beklenir. */
    private fun go(to: Int) {
        val turn = ++turn
        replay.go(to)
        render()
        val number = replay.number
        val analyst = analyst ?: return tell(replay.text)
        val plain = replay.text
        worker.execute {
            val answer = runCatching { analyst.text(number) }.getOrElse { "$plain ${Analyst.FAILURE}" }
            main.post { if (turn == this.turn) tell(answer) }
        }
    }

    private fun tell(words: String) {
        text.text = words
        val turn = turn
        speaker.say(words) { if (turn == this.turn) told() }
        // Kişi hamleyi tahtasında yaparken sıradakinin puanı hazırlanır.
        val number = replay.number + 1
        analyst?.takeIf { !replay.isAtEnd }?.let { worker.execute { runCatching { it.text(number) } } }
    }

    private fun told() = when {
        mode == Mode.STILL -> Unit
        replay.isAtEnd -> {
            mode = Mode.STILL
            render()
        }
        mode == Mode.PLAYING -> main.postDelayed({ go(replay.number + 1) }, 700).let {}
        else -> listen()
    }

    // Sesle ilerleme

    private fun startListening() {
        if (mode == Mode.LISTENING) return
        halt()
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            render()
            return requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), 1)
        }
        if (replay.isAtEnd) {
            replay.go(0)
            text.text = replay.text
        }
        mode = Mode.LISTENING
        render()
        listen()
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<String>, results: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, results)
        when (results.firstOrNull()) {
            PackageManager.PERMISSION_GRANTED -> startListening()
            PackageManager.PERMISSION_DENIED -> tell(NO_PERMISSION)
        }
    }

    /** Uygulama sustuktan sonra açılır, kendi sesini duymaz. */
    private fun listen() = listener.waitFor(
        ReplayCommand.EXPECTED, { texts, isSettled -> ReplayCommand.of(texts, isSettled) != null },
    ) { heard ->
        when (heard) {
            is Heard.Words -> when (ReplayCommand.of(heard.texts, true)) {
                ReplayCommand.PREVIOUS -> go(replay.number - 1)
                ReplayCommand.REPEAT -> go(replay.number)
                else -> go(replay.number + 1)
            }
            is Heard.Failed -> {
                halt()
                render()
                tell(if (heard.message == Listener.NO_PERMISSION) NO_PERMISSION else heard.message)
            }
        }
    }

    private fun askToDelete(number: Int) {
        halt()
        render()
        AlertDialog.Builder(this)
            .setTitle("Oyun $number silinsin mi?")
            .setMessage("Bu oyun geri getirilemez. Sonraki oyunların numarası bir azalır.")
            .setPositiveButton("Sil") { _, _ ->
                id?.let(app.archive::delete)
                finish()
            }
            .setNegativeButton("Vazgeç", null)
            .show()
    }

    override fun onStart() {
        super.onStart()
        speaker.whenReady {}
    }

    override fun onStop() {
        halt()
        if (!isFinishing) render()
        super.onStop()
    }

    override fun onDestroy() {
        halt()
        speaker.shutdown()
        tones.release()
        worker.shutdownNow()
        engine?.close()
        super.onDestroy()
    }

    companion object {
        private const val ID = "id"
        private const val ANALYSIS = "analysis"
        private const val NO_PERMISSION = "Mikrofon izni kapalı. Ayarlar ekranından açabilir ya da düğmelerle ilerleyebilirsin."

        /** Testler bilgisayardaki Stockfish'i verebilsin diye. */
        var createEngine: (Context) -> StockfishProcess = { StockfishProcess(AppModel.bundledStockfish(it)) }

        fun open(from: Activity, id: String, isAnalysis: Boolean = false) = from.startActivity(
            Intent(from, ReplayActivity::class.java).putExtra(ID, id).putExtra(ANALYSIS, isAnalysis),
        )
    }
}
