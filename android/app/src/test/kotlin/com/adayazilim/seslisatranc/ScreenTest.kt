package com.adayazilim.seslisatranc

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
import android.view.accessibility.AccessibilityNodeInfo
import android.view.inputmethod.EditorInfo
import android.widget.Button
import android.widget.CheckBox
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
import satranc.Phrases
import java.time.Duration
import java.util.Locale

/** Ekranı, konuşma sırasını ve gerçek Stockfish'i birlikte dener. STOCKFISH=/yol/stockfish verilmezse atlanır. */
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [36])
class ScreenTest {
    private val stockfish = System.getenv("STOCKFISH")
    private val store = FakeStore()
    private val app get() = RuntimeEnvironment.getApplication() as App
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
        MainActivity.createModel = { AppModel(it, this.app.settings, this.app.store, this.app.archive, stockfish!!.split(" ")) }
        App.createStore = { store }
        this.app.settings.hasSeenIntro = true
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
        assertEquals("önce rakibin hamlesi, sonra açılış", answer, spoken()[spoken().size - 2])
        assertTrue(spoken().last(), spoken().last().startsWith("Açılış: "))
        assertEquals(1, screen.model.details.size)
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
        assertTrue(screen.model.answer.startsWith("Mikrofon izni kapalı."))
        find(screen.window.decorView) { (it as? Button)?.text == "İzin sayfasını aç" }!!.performClick()
        assertEquals(android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS, shadowOf(screen).nextStartedActivity.action)
    }

    private fun box(dialog: android.app.AlertDialog, title: String) =
        find(dialog.window!!.decorView) { (it as? CheckBox)?.text == title } as CheckBox

    private fun openForm(): Pair<android.app.AlertDialog, List<Spinner>> {
        find(screen.window.decorView) { (it as? Button)?.text == "Yeni oyun" }!!.performClick()
        val dialog = ShadowDialog.getLatestDialog() as android.app.AlertDialog
        val pickers = mutableListOf<Spinner>()
        find(dialog.window!!.decorView) { if (it is Spinner) pickers += it; false }
        assertEquals(8, pickers.size)
        main.idle()
        return dialog to pickers
    }

    /** Puan, en iyi hamleler, açılış ve onay seçilir, uygulanır ve bir sonraki sefere hatırlanır. */
    @Test
    fun detailsAreChosenAndRemembered() {
        var (dialog, pickers) = openForm()
        assertEquals("Kaç hamle kapalıyken görünmez", View.GONE, pickers[6].visibility)
        // TalkBack'te yukarı kaydırma: Kapalı → Yalnız yazı → Yalnız ses → Yazı ve ses
        val score = pickers[4]
        fun info() = score.createAccessibilityNodeInfo()
        assertEquals("Artı eksi puanı", info().contentDescription)
        assertEquals("Kapalı", info().stateDescription)
        repeat(3) { assertTrue(score.performAccessibilityAction(AccessibilityNodeInfo.ACTION_SCROLL_FORWARD, null)) }
        assertFalse(score.performAccessibilityAction(AccessibilityNodeInfo.ACTION_SCROLL_FORWARD, null))
        assertEquals("Yazı ve ses", info().stateDescription)
        pickers[5].setSelection(1)
        main.idle()
        assertEquals(View.VISIBLE, pickers[6].visibility)
        pickers[6].setSelection(1)
        pickers[7].setSelection(0)
        box(dialog, "Hamlemi oynamadan önce sor").isChecked = true
        dialog.getButton(android.app.AlertDialog.BUTTON_POSITIVE).performClick()
        main.idle()
        settle()
        assertEquals("Piyon Edirne dört, doğru mu?", type("Edirne dört"))
        val answer = type("evet")
        assertTrue(answer, answer.startsWith("Piyon Edirne dört. Rakip: "))
        val details = screen.model.details
        assertEquals(2, details.size)
        assertTrue(details[0], details[0].startsWith("Puan: "))
        assertTrue(details[1], details[1].startsWith("En iyi 5 hamle. 1: "))
        assertEquals(listOf(answer, Phrases.spoken(details[0])), spoken().takeLast(2))

        controller.pause().stop().destroy()
        controller = Robolectric.buildActivity(MainActivity::class.java).setup()
        shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).onInitListener.onInit(TextToSpeech.SUCCESS)
        settle()
        val again = openForm()
        assertEquals(listOf(0, 0, 0, 0, 3, 1, 1, 0), again.second.map { it.selectedItemPosition })
        assertTrue(box(again.first, "Hamlemi oynamadan önce sor").isChecked)
    }

    @Test
    fun newGameFormStartsTimedGame() {
        val (dialog, pickers) = openForm()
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
        assertEquals(2, screen.model.choices.level)
        assertEquals(10, screen.model.choices.minutes)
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

    private fun reopen() {
        controller.pause().stop().destroy()
        controller = Robolectric.buildActivity(MainActivity::class.java).setup()
        shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).onInitListener.onInit(TextToSpeech.SUCCESS)
        settle()
    }

    /** Uygulama kapansa da oyun kaldığı yerden sürer. */
    @Test
    fun unfinishedGameIsOfferedAgain() {
        startGame()
        type("Edirne dört")
        reopen()
        assertTrue(screen.model.answer, screen.model.answer.startsWith("Yarım kalan oyunun var: seviye 1, beyaz sensin, 2. hamledesin."))
        assertNotNull(square("Edirne dört, beyaz piyon"))
        assertTrue(type("evet").startsWith("Rakibin son hamlesi: "))
        type("oyunu bitir")
        type("evet")
        reopen()
        assertTrue(screen.model.answer.startsWith("Sesli satranç, rakibin Stockfish. Beyaz mı"))
    }

    /** Biten oyun yalnız istendiyse saklanır; geri alınıp yeniden bitirilirse ikinci kez eklenmez. */
    @Test
    fun finishedGamesAreSavedIfChosen() {
        fun startFromForm(saves: Boolean) {
            val (dialog, _) = openForm()
            box(dialog, "Biten oyunu kaydet").let { if (it.isChecked != saves) it.performClick() }
            dialog.getButton(android.app.AlertDialog.BUTTON_POSITIVE).performClick()
            main.idle()
            settle()
        }
        assertTrue(app.archive.games.isEmpty())
        startFromForm(true)
        type("Edirne dört")
        type("oyunu bitir")
        val end = type("evet")
        assertTrue(end, end.endsWith("Oyunlarım'a Oyun 1 olarak kaydedildi."))
        type("geri al")
        type("Denizli dört")
        type("oyunu bitir")
        assertTrue(type("evet").endsWith("Oyunlarım'a Oyun 1 olarak kaydedildi."))
        assertEquals("d2d4", app.archive.games.single().moves[0])
        startFromForm(false)
        type("Edirne dört")
        type("oyunu bitir")
        assertFalse("kaydedildi" in type("evet"))
        startFromForm(true)
        type("Edirne dört")
        type("oyunu bitir")
        assertTrue(type("evet").endsWith("Oyunlarım'a Oyun 2 olarak kaydedildi."))
        assertEquals(2, app.archive.games.size)
    }

    /** Abonelik yokken ücret düğmeden önce söylenir; abonelik açılınca oyun kendiliğinden başlar. */
    @Test
    fun subscriptionIsExplainedThenOpensTheGame() {
        fun button() = find(screen.window.decorView) { (it as? Button)?.text == "İlk ay ücretsiz dene" && it.isShown }
        assertNull(button())
        store.become(Store.State.NONE)
        reopen()
        val cost = "İlk ay ücretsiz. Sonra ayda 49,99 TL, iptal etmezsen kendiliğinden yenilenir."
        assertTrue(screen.model.answer, screen.model.answer.endsWith(cost))
        assertTrue(spoken().last().endsWith(cost))
        button()!!.performClick()
        assertEquals(SubscriptionActivity::class.java.name, shadowOf(screen).nextStartedActivity.component!!.className)
        assertTrue(type("yeni oyun, seviye üç, beyaz benim").startsWith("Yeni oyun için abonelik gerekiyor."))
        store.become(Store.State.ACTIVE)
        settle()
        assertTrue(screen.model.answer.startsWith("Sesli satranç, rakibin Stockfish. Beyaz mı"))
        assertNull(button())
    }

    /** İnceleyici kodu girip oyun ekranına dönünce satın almadan oynar. */
    @Test
    fun codeOpensTheGame() {
        controller.pause().stop().destroy()
        store.state = Store.State.NONE
        val coded = CodeStore(store, app.settings, CodeStore.digest("DENEME"))
        MainActivity.createModel = { AppModel(it, app.settings, coded, app.archive, stockfish!!.split(" ")) }
        controller = Robolectric.buildActivity(MainActivity::class.java).setup()
        shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).onInitListener.onInit(TextToSpeech.SUCCESS)
        settle()
        assertTrue(type("beyaz").startsWith("Yeni oyun için abonelik gerekiyor."))
        controller.pause().stop()
        assertTrue(coded.openWithCode("deneme"))
        controller.start().resume()
        settle()
        assertTrue(screen.model.answer, screen.model.answer.startsWith("Sesli satranç, rakibin Stockfish. Beyaz mı"))
        type("beyaz")
        type("bir")
        assertTrue(screen.model.answer, "Rakip:" in type("Edirne dört"))
    }

    /** Mağaza hiç yanıt vermezse uygulama takılıp kalmaz. */
    @Test
    fun silentStoreDoesNotBlock() {
        controller.pause().stop().destroy()
        store.state = Store.State.UNKNOWN
        app.settings.wasSubscribed = true
        controller = Robolectric.buildActivity(MainActivity::class.java).setup()
        shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).onInitListener.onInit(TextToSpeech.SUCCESS)
        pass(3000)
        assertEquals(AppModel.State.THINKING, screen.model.state)
        pass(1100)
        settle()
        assertTrue(screen.model.answer.startsWith("Sesli satranç, rakibin Stockfish. Beyaz mı"))
    }

    /** Ayarlar ekranındaki hız ve bilgi seçimleri oyunda hemen geçerlidir. */
    @Test
    fun settingsTakeEffect() {
        app.settings.speed = SpeechSpeed.FAST
        app.settings.hasSignals = false
        screen.model.resume()
        startGame()
        Choices.load(app.settings.file).let { it.copy(preferences = it.preferences.copy(confirmsMoves = true)) }.save(app.settings.file)
        controller.pause().stop().start().resume()
        settle()
        assertEquals("Piyon Edirne dört, doğru mu?", type("Edirne dört"))
    }
}

class FakeStore : Store {
    override var state = Store.State.ACTIVE
    override var offer: Offer? = Offer("₺49,99", "P1M", "P1M")
    override var onChange: () -> Unit = {}
    var bought = 0
    var result: String? = null
    override fun refresh(done: (Boolean?) -> Unit) = done(if (state == Store.State.UNKNOWN) null else state == Store.State.ACTIVE)
    override fun buy(activity: android.app.Activity, done: (String?) -> Unit) {
        bought++
        done(result)
    }

    fun become(new: Store.State) {
        state = new
        onChange()
    }
}
