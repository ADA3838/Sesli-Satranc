package tr.deneme.seslisatranc

import android.Manifest
import android.app.Application
import android.content.ComponentName
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.ServiceInfo
import android.os.Bundle
import android.os.Looper
import android.speech.RecognitionService
import android.speech.SpeechRecognizer
import android.speech.tts.TextToSpeech
import android.view.KeyEvent
import android.view.View
import android.view.ViewGroup
import android.view.inputmethod.EditorInfo
import android.widget.Button
import android.widget.Spinner
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Assume.assumeTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.android.controller.ActivityController
import org.robolectric.annotation.Config
import org.robolectric.shadows.ShadowDialog
import org.robolectric.shadows.ShadowSpeechRecognizer
import org.robolectric.shadows.ShadowTextToSpeech
import java.time.Duration
import java.util.Locale

/** Ekranı, konuşma sırasını ve gerçek Stockfish'i birlikte dener. STOCKFISH=/yol/stockfish verilmezse atlanır. */
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [36])
class ScreenTest {
    private val stockfish = System.getenv("STOCKFISH")
    private lateinit var controller: ActivityController<MainActivity>
    private val screen get() = controller.get()
    private val main = shadowOf(Looper.getMainLooper())
    private val microphone get() = shadowOf(ShadowSpeechRecognizer.getLatestSpeechRecognizer())

    @Before
    fun open() {
        assumeTrue("STOCKFISH verilmedi", stockfish != null)
        val app = RuntimeEnvironment.getApplication()
        addRecognizer(app)
        shadowOf(app).grantPermissions(Manifest.permission.RECORD_AUDIO)
        ShadowTextToSpeech.addLanguageAvailability(Locale.forLanguageTag("tr-TR"))
        MainActivity.createModel = { AppModel(it, stockfish!!.split(" ")) }
        controller = Robolectric.buildActivity(MainActivity::class.java).setup()
        shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).onInitListener.onInit(TextToSpeech.SUCCESS)
        settle()
    }

    @After
    fun close() {
        if (stockfish != null) controller.pause().stop().destroy()
    }

    private fun addRecognizer(app: Application) {
        val name = ComponentName(app.packageName, "Taniyici")
        shadowOf(app.packageManager).addOrUpdateService(
            ServiceInfo().apply {
                packageName = name.packageName
                this.name = name.className
            },
        )
        shadowOf(app.packageManager).addIntentFilterForService(name, IntentFilter(RecognitionService.SERVICE_INTERFACE))
    }

    /** Oyun düşünmeyi, uygulama konuşmayı bitirene kadar bekler. */
    private fun settle() {
        val end = System.nanoTime() + 20_000_000_000
        while (true) {
            main.idle()
            if (screen.model.state == AppModel.State.IDLE) return
            check(System.nanoTime() < end) { "bitmedi: ${screen.model.state}" }
            Thread.sleep(20)
        }
    }

    private fun pass(milliseconds: Long) = main.idleFor(Duration.ofMillis(milliseconds))

    private fun type(text: String): String {
        screen.input.setText(text)
        screen.input.onEditorAction(EditorInfo.IME_ACTION_SEND)
        settle()
        return screen.model.answer
    }

    private fun openMicrophone() {
        screen.talk.performClick()
        assertEquals(AppModel.State.LISTENING, screen.model.state)
        pass(200)
    }

    private fun heard(vararg texts: String) =
        Bundle().apply { putStringArrayList(SpeechRecognizer.RESULTS_RECOGNITION, arrayListOf(*texts)) }

    private fun spoken(): List<String> =
        shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).spokenTextList

    private fun find(view: View, test: (View) -> Boolean): View? {
        if (test(view)) return view
        if (view !is ViewGroup) return null
        return (0 until view.childCount).firstNotNullOfOrNull { find(view.getChildAt(it), test) }
    }

    private fun square(description: String) =
        find(screen.window.decorView) { it.contentDescription == description }

    private fun startGame() {
        type("beyaz")
        assertTrue(type("bir").startsWith("Yeni oyun, seviye 1, beyaz sensin."))
    }

    @Test
    fun typedMoveIsAnsweredAndBoardChanges() {
        assertTrue(screen.model.answer.startsWith("Sesli satranç, rakibin Stockfish."))
        startGame()
        assertNotNull(square("Edirne iki, beyaz piyon"))
        val answer = type("Edirne dört")
        assertTrue(answer, answer.startsWith("Piyon Edirne dört. Rakip: "))
        assertEquals(answer, spoken().last())
        assertNotNull(square("Edirne iki, boş"))
        assertNotNull(square("Edirne dört, beyaz piyon"))
        assertEquals("", screen.input.text.toString())
        assertTrue(type("en iyi beş hamle").startsWith("En iyi 5 hamle. 1: "))
    }

    /** Tek dokunuş yeter: hamle anlaşılınca mikrofon kapanır, yanıttan sonra kendiliğinden açılmaz. */
    @Test
    fun oneTapIsEnoughForAMove() {
        startGame()
        openMicrophone()
        val first = ShadowSpeechRecognizer.getLatestSpeechRecognizer()
        microphone.triggerOnPartialResults(heard("at Fatsa"))
        pass(1000)
        assertEquals("yarım söz beklenir", AppModel.State.LISTENING, screen.model.state)
        microphone.triggerOnPartialResults(heard("at Fatsa üç"))
        // Yarım saniye sessizlik, sonra son sonuç için en çok yarım saniye.
        pass(1050)
        assertFalse(screen.model.state == AppModel.State.LISTENING)
        settle()
        assertTrue(screen.model.answer, screen.model.answer.startsWith("At Fatsa üç. Rakip: "))
        assertEquals("Konuş", screen.talk.text)
        pass(5000)
        assertEquals(AppModel.State.IDLE, screen.model.state)
        assertEquals("mikrofon yeniden açılmadı", first, ShadowSpeechRecognizer.getLatestSpeechRecognizer())
    }

    /** Hiçbir şey duyulmazsa ya da söz anlaşılmazsa uygulama konuşmaz. */
    @Test
    fun staysQuietWhenNothingIsUnderstood() {
        startGame()
        type("Edirne dört")
        val before = spoken().size
        val answer = screen.model.answer
        openMicrophone()
        microphone.triggerOnError(SpeechRecognizer.ERROR_NO_MATCH)
        settle()
        openMicrophone()
        microphone.triggerOnResults(heard("hava çok güzel"))
        settle()
        openMicrophone()
        pass(7000 + 2500 + 100)
        settle()
        assertEquals(before, spoken().size)
        assertEquals(answer, screen.model.answer)
    }

    @Test
    fun recognizerProblemIsExplained() {
        openMicrophone()
        microphone.triggerOnError(SpeechRecognizer.ERROR_NETWORK)
        settle()
        assertTrue(screen.model.answer.startsWith("Ses tanıma internete ulaşamadı."))
        // Meşgulse bir kez kendiliğinden yeniden dener.
        openMicrophone()
        val busy = ShadowSpeechRecognizer.getLatestSpeechRecognizer()
        microphone.triggerOnError(SpeechRecognizer.ERROR_RECOGNIZER_BUSY)
        pass(500)
        assertEquals(AppModel.State.LISTENING, screen.model.state)
        assertFalse(busy == ShadowSpeechRecognizer.getLatestSpeechRecognizer())
        microphone.triggerOnResults(heard("siyah"))
        settle()
        assertEquals("Kaçıncı seviye? Bir en kolay, sekiz en zor.", screen.model.answer)
    }

    /** TalkBack'te iki parmakla çift dokunma medya düğmesi olarak gelir. */
    @Test
    fun mediaButtonOpensMicrophone() {
        val key = Intent(Intent.ACTION_MEDIA_BUTTON)
            .putExtra(Intent.EXTRA_KEY_EVENT, KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE))
        assertTrue(screen.mediaButtons.onMediaButtonEvent(key))
        assertEquals(AppModel.State.LISTENING, screen.model.state)
        assertEquals("ad değişmez, TalkBack mikrofona karışmaz", "Konuş", screen.talk.contentDescription)
    }

    @Test
    fun asksForMicrophonePermission() {
        shadowOf(RuntimeEnvironment.getApplication()).denyPermissions(Manifest.permission.RECORD_AUDIO)
        screen.talk.performClick()
        assertEquals(Manifest.permission.RECORD_AUDIO, shadowOf(screen).lastRequestedPermission.requestedPermissions[0])
        screen.onRequestPermissionsResult(1, arrayOf(Manifest.permission.RECORD_AUDIO), intArrayOf(-1))
        settle()
        assertTrue(screen.model.answer.startsWith("Mikrofon izni gerekiyor."))
    }

    @Test
    fun newGameFormStartsTimedGame() {
        find(screen.window.decorView) { (it as? Button)?.text == "Yeni oyun" }!!.performClick()
        val dialog = ShadowDialog.getLatestDialog() as android.app.AlertDialog
        val pickers = mutableListOf<Spinner>()
        find(dialog.window!!.decorView) { if (it is Spinner) pickers += it; false }
        assertEquals(4, pickers.size)
        pickers[1].setSelection(1)
        pickers[2].setSelection(3)
        main.idle()
        pickers[3].setSelection(3)
        dialog.getButton(android.app.AlertDialog.BUTTON_POSITIVE).performClick()
        main.idle()
        settle()
        assertEquals(
            "Yeni oyun, seviye 2, beyaz sensin. Süre 10 dakika, hamle başına 5 saniye ek. Hamleni söyle.",
            screen.model.answer,
        )
        val end = System.nanoTime() + 5_000_000_000
        while (screen.model.clock.isEmpty() && System.nanoTime() < end) {
            Thread.sleep(50)
            main.idle()
        }
        assertEquals("Sen 10:00, rakip 10:00", screen.model.clock)
        assertEquals(2, screen.model.level)
    }

    @Test
    fun analysisButtonsReplaceGameButtons() {
        fun isShown(title: String) = find(screen.window.decorView) { (it as? Button)?.text == title }!!.isShown
        startGame()
        type("Edirne dört")
        assertTrue(isShown("Analiz"))
        type("analiz")
        assertTrue(isShown("Geri"))
        assertFalse(isShown("Analiz"))
        type("oyuna dön")
        assertTrue(isShown("Analiz"))
    }

    /** Uygulama arkaya geçince mikrofon kapanır. */
    @Test
    fun microphoneClosesInBackground() {
        openMicrophone()
        controller.pause().stop()
        assertEquals(AppModel.State.IDLE, screen.model.state)
        pass(20_000)
        assertNull(find(screen.window.decorView) { (it as? Button)?.text == "Dinliyorum" })
        controller.start().resume()
    }
}
