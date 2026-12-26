package com.adayazilim.seslisatranc

import android.app.Activity
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Canvas
import android.os.Looper
import android.speech.tts.TextToSpeech
import android.view.View
import org.junit.Assume.assumeTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode
import org.robolectric.shadows.ShadowTextToSpeech
import java.io.File
import java.util.Locale

/** Ekranların görünüşünü resme çizer, gözle bakmak için. RESIM=/klasör verilmezse atlanır. */
@RunWith(RobolectricTestRunner::class)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
class PictureTest {
    private val main = shadowOf(Looper.getMainLooper())

    private fun save(screen: Activity, name: String, height: Int = 2340) {
        main.idle()
        val view = screen.window.decorView
        view.measure(
            View.MeasureSpec.makeMeasureSpec(1080, View.MeasureSpec.EXACTLY),
            View.MeasureSpec.makeMeasureSpec(height, View.MeasureSpec.EXACTLY),
        )
        view.layout(0, 0, view.measuredWidth, view.measuredHeight)
        val picture = Bitmap.createBitmap(view.width, view.height, Bitmap.Config.ARGB_8888)
        view.draw(Canvas(picture))
        File(System.getenv("RESIM"), "$name.png").outputStream().use { picture.compress(Bitmap.CompressFormat.PNG, 90, it) }
    }

    private inline fun <reified T : Activity> open(intent: Intent = Intent()): T =
        Robolectric.buildActivity(T::class.java, intent).setup().get()

    private fun all(suffix: String) {
        assumeTrue(System.getenv("RESIM") != null && System.getenv("STOCKFISH") != null)
        val app = RuntimeEnvironment.getApplication() as App
        val store = FakeStore().also { it.state = Store.State.NONE }
        App.createStore = { store }
        MainActivity.createModel = { AppModel(it, app.settings, app.store, app.archive, listOf(System.getenv("STOCKFISH")!!)) }
        ShadowTextToSpeech.addLanguageAvailability(Locale.forLanguageTag("tr-TR"))
        val intro = open<IntroActivity>()
        save(intro, "tanitim$suffix")
        save(open<SubscriptionActivity>(), "abonelik$suffix")
        save(open<SettingsActivity>(), "ayarlar$suffix", 3200)
        save(open<MenuActivity>(), "menu$suffix")
        save(open<TextActivity>(Intent().putExtra("topic", TextActivity.HELP)), "yardim$suffix")
        for (id in listOf("a", "b", "c")) {
            app.archive.save(satranc.FinishedGame(satranc.Side.WHITE, 2, listOf("e2e4", "e7e5", "g1f3"), "Oyunu bıraktın.", id))
        }
        save(open<GamesActivity>(), "oyunlarim$suffix")
        val saved = open<ReplayActivity>(Intent().putExtra("id", "b"))
        save(saved, "kayitli-oyun$suffix", 3200)
        ReplayActivity.createEngine = { satranc.StockfishProcess(listOf(System.getenv("STOCKFISH")!!)) }
        val analysis = open<ReplayActivity>(Intent().putExtra("id", "b").putExtra("analysis", true))
        save(analysis, "analiz$suffix", 3200)
        app.settings.hasSeenIntro = true
        val screen = open<MainActivity>()
        shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).onInitListener.onInit(TextToSpeech.SUCCESS)
        fun settle() {
            val end = System.nanoTime() + 15_000_000_000
            while (System.nanoTime() < end) {
                main.idle()
                if (screen.model.state == AppModel.State.IDLE) return
                Thread.sleep(20)
            }
        }
        settle()
        save(screen, "oyun-abonelik$suffix")
        store.become(Store.State.ACTIVE)
        settle()
        for (text in listOf("beyaz", "üç", "Edirne dört")) {
            screen.model.send(text)
            settle()
        }
        save(screen, "oyun$suffix", 3400)
    }

    @Test
    @Config(sdk = [36], qualifiers = "w411dp-h891dp-420dpi")
    fun light() = all("")

    @Test
    @Config(sdk = [36], qualifiers = "w411dp-h891dp-night-420dpi")
    fun dark() = all("-koyu")
}
