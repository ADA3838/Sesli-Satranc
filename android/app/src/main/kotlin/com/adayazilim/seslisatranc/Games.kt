package com.adayazilim.seslisatranc

import android.app.Activity
import android.app.AlertDialog
import android.content.Intent
import android.os.Handler
import android.os.Looper
import android.widget.Button
import android.widget.TextView
import satranc.Replay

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

/** Saklanan oyunun bütün hamlelerini baştan sona ya da her dokunuşta sıradaki hamleyi dinletir. */
class ReplayActivity : Page() {
    private val speaker by lazy { Speaker(this, app.settings) }
    private val main = Handler(Looper.getMainLooper())
    private val id get() = intent.getStringExtra(ID)
    private lateinit var replay: Replay
    private lateinit var text: TextView
    private lateinit var board: BoardView
    private lateinit var play: Button
    private var isPlaying = false
    private val playNext = Runnable { if (isPlaying) go(replay.number + 1) }

    override fun build() {
        val at = app.archive.games.indexOfFirst { it.id == id }
        if (at < 0) return finish()
        replay = Replay(app.archive.games[at])
        title("Oyun ${at + 1}")
        text = paragraph("").apply { textSize = 22f }
        play = button("", ::togglePlay)
        button("Sıradaki hamle") { step(replay.number + 1) }
        button("Önceki hamle") { step(replay.number - 1) }
        button("Başa dön") { step(0) }
        board = add(BoardView(this))
        button("Oyunu sil") { askToDelete(at + 1) }
        backButton()
        render()
    }

    private fun render() {
        text.text = replay.text
        play.text = if (isPlaying) "Durdur" else "Tüm hamleleri dinle"
        board.show(replay.position, replay.lastMove)
    }

    private fun step(to: Int) {
        isPlaying = false
        go(to)
    }

    private fun togglePlay() {
        isPlaying = !isPlaying
        if (isPlaying) return go(1)
        main.removeCallbacks(playNext)
        speaker.stop()
        render()
    }

    /** Konumu gösterir ve söyler; baştan sona dinlenirken söz bitince sonraki hamleye geçer. */
    private fun go(to: Int) {
        main.removeCallbacks(playNext)
        replay.go(to)
        val at = replay.number
        render()
        speaker.say(replay.text) {
            if (!isPlaying || replay.number != at) return@say
            if (replay.isAtEnd) {
                isPlaying = false
                render()
            } else {
                main.postDelayed(playNext, 700)
            }
        }
    }

    private fun askToDelete(number: Int) {
        if (isPlaying) togglePlay()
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
        isPlaying = false
        main.removeCallbacks(playNext)
        speaker.stop()
        if (!isFinishing) render()
        super.onStop()
    }

    override fun onDestroy() {
        speaker.shutdown()
        super.onDestroy()
    }

    companion object {
        private const val ID = "id"
        fun open(from: Activity, id: String) =
            from.startActivity(Intent(from, ReplayActivity::class.java).putExtra(ID, id))
    }
}
