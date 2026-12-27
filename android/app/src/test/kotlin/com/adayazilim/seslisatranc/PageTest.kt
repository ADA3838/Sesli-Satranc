package com.adayazilim.seslisatranc

import android.Manifest
import android.app.Activity
import android.content.ComponentName
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.ServiceInfo
import android.os.Bundle
import android.os.Looper
import android.speech.RecognitionService
import android.speech.SpeechRecognizer
import android.speech.tts.TextToSpeech
import android.view.View
import android.view.ViewGroup
import android.view.accessibility.AccessibilityManager
import android.widget.Button
import android.widget.CheckBox
import android.widget.Spinner
import android.widget.TextView
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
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
import org.robolectric.annotation.Config
import org.robolectric.shadows.ShadowSpeechRecognizer
import org.robolectric.shadows.ShadowTextToSpeech
import satranc.Delivery
import satranc.FinishedGame
import satranc.Side
import satranc.StockfishProcess
import java.util.Locale

/** Oyun dışındaki ekranlar. */
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [26, 36])
class PageTest {
    private val app get() = RuntimeEnvironment.getApplication() as App
    private val store = FakeStore()

    @Before
    fun prepare() {
        App.createStore = { store }
        ShadowTextToSpeech.addLanguageAvailability(Locale.forLanguageTag("tr-TR"))
    }

    private fun views(view: View): List<View> =
        listOf(view) + ((view as? ViewGroup)?.let { g -> (0 until g.childCount).flatMap { views(g.getChildAt(it)) } } ?: emptyList())

    private fun Activity.all() = views(window.decorView).filter { it.visibility == View.VISIBLE }
    private fun Activity.texts() = all().filterIsInstance<TextView>().map { it.text.toString() }
    private fun Activity.press(title: String) {
        all().filterIsInstance<Button>().single { it.text.toString() == title }.performClick()
        shadowOf(Looper.getMainLooper()).idle()
    }

    private inline fun <reified T : Activity> open(intent: Intent = Intent()) =
        Robolectric.buildActivity(T::class.java, intent).setup().also { shadowOf(Looper.getMainLooper()).idle() }

    private fun voiceReady() = shadowOf(Looper.getMainLooper()).let {
        shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).onInitListener.onInit(TextToSpeech.SUCCESS)
        it.idle()
    }

    private fun spoken() = shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).spokenTextList

    @Test
    fun firstLaunchShowsIntroOnce() {
        val main = open<MainActivity>()
        assertEquals(IntroActivity::class.java.name, shadowOf(main.get()).nextStartedActivity.component!!.className)
        main.pause().stop().destroy()
        app.settings.hasSeenIntro = true
        assertNull(shadowOf(open<MainActivity>().get()).nextStartedActivity)
    }

    /** Mikrofonun neden istendiği izin penceresinden önce söylenir; reddeden de sona varır. */
    @Test
    fun introIsReadAloudAndAsksForMicrophone() {
        shadowOf(app).denyPermissions(Manifest.permission.RECORD_AUDIO)
        val intro = open<IntroActivity>().get()
        voiceReady()
        assertTrue(spoken().last(), spoken().last().startsWith("Sesli Satranç'a hoş geldin. Burada Stockfish'e karşı"))
        repeat(3) { intro.press("Devam") }
        assertTrue(spoken().last().startsWith("Mikrofon izni. Devam'a dokununca"))
        assertNull(shadowOf(intro).lastRequestedPermission)
        intro.press("Devam")
        assertEquals(Manifest.permission.RECORD_AUDIO, shadowOf(intro).lastRequestedPermission.requestedPermissions[0])
        intro.onRequestPermissionsResult(1, arrayOf(Manifest.permission.RECORD_AUDIO), intArrayOf(-1))
        assertEquals(4, intro.at)
        assertFalse(app.settings.hasSeenIntro)
        intro.press("Başla")
        assertTrue(app.settings.hasSeenIntro)
        assertTrue(intro.isFinishing)
    }

    /** TalkBack açıkken iki ses birden konuşmaz. */
    @Test
    fun screenReaderIsNotTalkedOver() {
        shadowOf(app.getSystemService(AccessibilityManager::class.java)).setTouchExplorationEnabled(true)
        val intro = open<IntroActivity>().get()
        voiceReady()
        intro.press("Devam")
        assertTrue(spoken().isEmpty())
        assertFalse("Yeniden oku" in intro.texts())
        store.state = Store.State.NONE
        open<SubscriptionActivity>()
        voiceReady()
        assertTrue(spoken().isEmpty())
    }

    @Test
    fun settingsAreSavedAtOnce() {
        val screen = open<SettingsActivity>().get()
        voiceReady()
        val pickers = screen.all().filterIsInstance<Spinner>()
        assertEquals("hız, puan, en iyi hamleler, açılış", 4, pickers.size)
        pickers[0].setSelection(3)
        pickers[1].setSelection(3)
        screen.all().filterIsInstance<CheckBox>().forEach { it.performClick() }
        shadowOf(Looper.getMainLooper()).idle()
        assertEquals(SpeechSpeed.FAST, app.settings.speed)
        assertFalse(app.settings.hasSignals)
        assertFalse(app.settings.hasVibration)
        val saved = Choices.load(app.settings.file).preferences
        assertEquals(Delivery.BOTH, saved.score)
        assertTrue(saved.confirmsMoves)
        screen.press("Sesi dinle")
        assertTrue(spoken().last().startsWith("At Fatsa üç."))
    }

    @Test
    fun missingTurkishVoiceIsTold() {
        val screen = open<SettingsActivity>().get()
        shadowOf(ShadowTextToSpeech.getLastTextToSpeechInstance()).onInitListener.onInit(TextToSpeech.ERROR)
        shadowOf(Looper.getMainLooper()).idle()
        assertTrue(screen.texts().any { it.startsWith("Telefonunda Türkçe konuşma sesi bulunamadı.") })
    }

    /** Ücret, satın alma düğmesinden önce yazar, okunur ve düğmenin adında da geçer. */
    @Test
    fun priceIsTold() {
        store.state = Store.State.NONE
        val screen = open<SubscriptionActivity>().get()
        voiceReady()
        val cost = "İlk ay ücretsiz. Sonra ayda 49,99 TL, iptal etmezsen kendiliğinden yenilenir."
        assertTrue(spoken().last(), cost in spoken().last())
        val texts = screen.texts()
        assertTrue(texts.indexOf(cost) in 0 until texts.indexOf("İlk ay ücretsiz dene"))
        val buy = screen.all().filterIsInstance<Button>().single { it.text == "İlk ay ücretsiz dene" }
        assertEquals("İlk ay ücretsiz dene. $cost", buy.contentDescription)
        buy.performClick()
        assertEquals(1, store.bought)
        assertTrue("Satın alma yapılmadı, senden ücret alınmadı." in screen.texts())
        // Denemesini daha önce kullanan kişiye ücretsiz denmez.
        store.offer = Offer("₺49,99", "P1M", null)
        store.become(Store.State.NONE)
        assertTrue("Ücreti ayda 49,99 TL, iptal etmezsen kendiliğinden yenilenir." in screen.texts())
        assertFalse(screen.texts().any { "ücretsiz" in it })
        store.become(Store.State.ACTIVE)
        assertTrue("Aboneliğin açık, her şeyi kullanabilirsin." in screen.texts())
    }

    /** Google Play inceleyicisi satın almadan girer; yanlış kod açmaz, kod kaldırılınca abonelik yine gerekir. */
    @Test
    fun codeOpensEverythingWithoutPurchase() {
        store.state = Store.State.NONE
        fun make() = CodeStore(store, app.settings, CodeStore.digest("DENEME2345DENEME2345"))
        App.createStore = { make() }
        val screen = open<SubscriptionActivity>().get()
        voiceReady()
        fun enter(code: String) {
            screen.press("Giriş kodu gir")
            val dialog = org.robolectric.shadows.ShadowDialog.getLatestDialog() as android.app.AlertDialog
            val field = views(dialog.window!!.decorView).filterIsInstance<android.widget.EditText>().single()
            assertEquals("TalkBack kutunun adını okur", "Giriş kodu", field.hint)
            field.setText(code)
            dialog.getButton(android.app.AlertDialog.BUTTON_POSITIVE).performClick()
            shadowOf(Looper.getMainLooper()).idle()
        }
        for (wrong in listOf("", "DENEME2345", CodeStore.digest("DENEME2345DENEME2345"))) {
            enter(wrong)
            assertEquals(Store.State.NONE, app.store.state)
            assertTrue("Bu kod geçerli değil. Denetleyip yeniden dene." in screen.texts())
        }
        enter(" deneme-2345-DENEME-2345 ")
        assertEquals(Store.State.ACTIVE, app.store.state)
        assertTrue("Kod kabul edildi. Artık oynayabilirsin." in screen.texts())
        assertTrue(spoken().last(), "Kod kabul edildi." in spoken().last())
        assertFalse("Giriş kodu gir" in screen.texts() || "İlk ay ücretsiz dene" in screen.texts())
        assertEquals("satın alma sayılmaz", false, app.settings.wasSubscribed)
        assertEquals(0, store.bought)
        // Uygulama kapanıp açılınca ve mağazaya ulaşılamayınca da açık kalır; kod değişirse kapanır.
        store.state = Store.State.UNKNOWN
        assertEquals(Store.State.ACTIVE, make().state)
        assertEquals(Store.State.UNKNOWN, CodeStore(store, app.settings, CodeStore.digest("BASKA")).state)
        store.state = Store.State.NONE
        screen.press("Giriş kodunu kaldır")
        assertEquals(Store.State.NONE, app.store.state)
        assertTrue("İlk ay ücretsiz dene" in screen.texts() && "Giriş kodu gir" in screen.texts())
    }

    /** Kodun kendisi depoda ve pakette durmaz, yalnız özeti durur; bilinen kolay sözler açmaz. */
    @Test
    fun shippedCodeIsNotGuessable() {
        store.state = Store.State.NONE
        val shipped = CodeStore(store, app.settings)
        for (guess in listOf("", "google", "test", "inceleme", "12345678901234567890")) assertFalse(shipped.openWithCode(guess))
        assertEquals(Store.State.NONE, shipped.state)
        // INCELEME_KODU verilirse gerçek kod da denenir; kod depoya yazılmaz.
        System.getenv("INCELEME_KODU")?.let { assertTrue("kod özetle uyuşmuyor", shipped.openWithCode(it)) }
    }

    @Test
    fun periodsAreReadable() {
        assertEquals("1 ay", Offer.length("P1M"))
        assertEquals("30 gün", Offer.length("P4W2D"))
        assertEquals("İlk 14 gün ücretsiz dene", Offer("₺49,99", "P1M", "P2W").buttonTitle)
        assertEquals("1 yıl 6 ay", Offer.length("P1Y6M"))
        assertEquals("49,99 TL", Offer.readable("₺49,99"))
        assertEquals("49,99 TL", Offer.readable("49,99\u00A0₺"))
        assertEquals("$1.99", Offer.readable("$1.99"))
    }

    @Test
    fun menuSharesWritesAndOpensPages() {
        val menu = open<MenuActivity>().get()
        fun next() = shadowOf(menu).nextStartedActivity
        menu.press("Uygulamayı paylaş")
        @Suppress("DEPRECATION")
        val shared = next().getParcelableExtra<Intent>(Intent.EXTRA_INTENT)!!.getStringExtra(Intent.EXTRA_TEXT)!!
        assertTrue(shared, shared.endsWith("https://play.google.com/store/apps/details?id=com.adayazilim.seslisatranc"))
        menu.press("Bize yaz")
        assertEquals("mailto:adayazilim00@gmail.com", next().dataString)
        for (title in listOf("Gizlilik", "Abonelik koşulları", "Hakkında ve lisanslar")) {
            menu.press(title)
            val page = open<TextActivity>(next()).get()
            assertEquals(title, page.title)
            assertTrue(page.texts().size > 6)
        }
        menu.press("Abonelik")
        assertEquals(SubscriptionActivity::class.java.name, next().component!!.className)
    }

    @Test
    fun licenceIsComplete() {
        val page = open<TextActivity>(Intent().putExtra("topic", TextActivity.LICENCE)).get()
        val all = page.texts().joinToString(" ")
        assertTrue("TERMS AND CONDITIONS" in all && "END OF TERMS AND CONDITIONS" in all && "15. Disclaimer of Warranty." in all)
    }

    private fun saveGames() = listOf("a", "b", "c").forEach {
        app.archive.save(FinishedGame(Side.WHITE, 2, listOf("e2e4", "e7e5", "g1f3"), "Oyunu bıraktın.", it))
    }

    /** Listede yalnız numara görünür; silmeden önce bir kez sorulur ve numaralar boşluksuz kalır. */
    @Test
    fun savedGamesAreListedAndDeleted() {
        assertTrue(open<GamesActivity>().get().texts().any { it.startsWith("Henüz kaydedilmiş oyunun yok.") })
        saveGames()
        val list = open<GamesActivity>()
        assertEquals(listOf("Oyunlarım", "Oyun 1", "Oyun 2", "Oyun 3", "Geri"), list.get().texts())
        list.get().press("Oyun 2")
        list.pause().stop()
        val page = open<ReplayActivity>(shadowOf(list.get()).nextStartedActivity).get()
        assertEquals("Oyun 2", page.title)
        page.press("Oyunu sil")
        fun dialog() = org.robolectric.shadows.ShadowDialog.getLatestDialog() as android.app.AlertDialog
        dialog().getButton(android.app.AlertDialog.BUTTON_NEGATIVE).performClick()
        shadowOf(Looper.getMainLooper()).idle()
        assertEquals(3, app.archive.games.size)
        page.press("Oyunu sil")
        dialog().getButton(android.app.AlertDialog.BUTTON_POSITIVE).performClick()
        shadowOf(Looper.getMainLooper()).idle()
        assertTrue(page.isFinishing)
        assertEquals(listOf("a", "c"), app.archive.games.map { it.id })
        list.start().resume()
        assertEquals(listOf("Oyunlarım", "Oyun 1", "Oyun 2", "Geri"), list.get().texts())
    }

    @Test
    fun savedGameIsPlayedBack() {
        saveGames()
        val page = open<ReplayActivity>(Intent().putExtra("id", "a")).get()
        voiceReady()
        assertTrue("Başlangıç. Beyaz sendin, seviye 2." in page.texts())
        assertTrue("açılışta ekran okuyucuyla çakışmaz", spoken().isEmpty())
        page.press("Sıradaki hamle")
        assertEquals("1. hamle. Beyaz: Piyon Edirne dört. Siyah: Piyon Edirne beş.", spoken().last())
        page.press("Sıradaki hamle")
        assertEquals("2. hamle. Beyaz: At Fatsa üç. Oyunu bıraktın.", spoken().last())
        page.press("Önceki hamle")
        assertTrue(spoken().last().startsWith("1. hamle."))
        val before = spoken().size
        page.press("Tüm hamleleri dinle")
        shadowOf(Looper.getMainLooper()).idleFor(java.time.Duration.ofSeconds(20))
        assertEquals(listOf("1. hamle", "2. hamle"), spoken().drop(before).map { it.substringBefore(". Beyaz") })
        assertTrue("Tüm hamleleri dinle" in page.texts())
    }

    private fun pass(milliseconds: Long) =
        shadowOf(Looper.getMainLooper()).idleFor(java.time.Duration.ofMillis(milliseconds))

    private val recognizer get() = ShadowSpeechRecognizer.getLatestSpeechRecognizer()
    private fun words(vararg texts: String) =
        Bundle().apply { putStringArrayList(SpeechRecognizer.RESULTS_RECOGNITION, arrayListOf(*texts)) }

    private fun addRecognizer() {
        val name = ComponentName(app.packageName, "Taniyici")
        shadowOf(app.packageManager).addOrUpdateService(
            ServiceInfo().apply {
                packageName = name.packageName
                this.name = name.className
            },
        )
        shadowOf(app.packageManager).addIntentFilterForService(name, IntentFilter(RecognitionService.SERVICE_INTERFACE))
    }

    /** Söz gelene kadar sınırsız bekler, konuşurken dinlemez, dinlerken ekrandaki adları komut sanmaz. */
    @Test
    fun savedGameAdvancesByVoice() {
        addRecognizer()
        saveGames()
        shadowOf(app).denyPermissions(Manifest.permission.RECORD_AUDIO)
        val controller = open<ReplayActivity>(Intent().putExtra("id", "a"))
        val page = controller.get()
        voiceReady()
        page.press("Sesle ilerle")
        assertEquals(Manifest.permission.RECORD_AUDIO, shadowOf(page).lastRequestedPermission.requestedPermissions[0])
        shadowOf(app).grantPermissions(Manifest.permission.RECORD_AUDIO)
        page.onRequestPermissionsResult(1, arrayOf(Manifest.permission.RECORD_AUDIO), intArrayOf(0))
        pass(100)
        assertTrue("dinlerken uygulama susar", spoken().isEmpty())
        assertTrue(page.texts().none { it == "Sıradaki hamle" || "sıradaki" in it.lowercase() })

        // Android her birkaç saniyede bir dinlemeyi bitirir: yeniden açılır, süre sınırı yoktur.
        repeat(100) {
            val old = recognizer
            shadowOf(old).triggerOnError(SpeechRecognizer.ERROR_SPEECH_TIMEOUT)
            pass(150)
            assertFalse(old == recognizer)
        }
        shadowOf(recognizer).triggerOnPartialResults(words("piyonu koydum"))
        pass(100)
        assertTrue(spoken().isEmpty())
        shadowOf(recognizer).triggerOnPartialResults(words("sıradaki"))
        pass(100)
        assertTrue("söz bitmeden konuşulmaz", spoken().isEmpty())
        val heardBy = recognizer
        shadowOf(heardBy).triggerOnPartialResults(words("sıradaki hamle"))
        assertEquals("1. hamle. Beyaz: Piyon Edirne dört. Siyah: Piyon Edirne beş.", spoken().single())
        assertEquals("konuşurken mikrofon kapalı", heardBy, recognizer)
        pass(3000)
        assertFalse("söz bitince yeniden dinler", heardBy == recognizer)

        shadowOf(recognizer).triggerOnResults(words("tekrar"))
        assertEquals(2, spoken().size)
        assertTrue(spoken().last().startsWith("1. hamle."))
        pass(3000)
        page.press("Durdur")
        val stopped = recognizer
        pass(60_000)
        assertEquals("durdurulunca dinlemez", stopped, recognizer)
        assertTrue("Sıradaki hamle" in page.texts())

        page.press("Sesle ilerle")
        shadowOf(recognizer).triggerOnResults(words("sıradaki hamle"))
        assertEquals("2. hamle. Beyaz: At Fatsa üç. Oyunu bıraktın.", spoken().last())
        pass(3000)
        assertFalse("oyun bitince dinleme de biter", "Durdur" in page.texts())

        page.press("Sesle ilerle")
        val open = recognizer
        controller.pause().stop()
        pass(60_000)
        assertEquals("ekrandan çıkınca dinlemez", open, recognizer)
    }

    /** İnternet yoksa ya da tanıma bozuksa sonsuza kadar denemez. */
    @Test
    fun brokenRecognizerIsReported() {
        addRecognizer()
        saveGames()
        shadowOf(app).grantPermissions(Manifest.permission.RECORD_AUDIO)
        val page = open<ReplayActivity>(Intent().putExtra("id", "a")).get()
        voiceReady()
        page.press("Sesle ilerle")
        repeat(4) {
            assertTrue(spoken().isEmpty())
            shadowOf(recognizer).triggerOnError(SpeechRecognizer.ERROR_NETWORK)
            pass(1100)
        }
        assertTrue(spoken().single().startsWith("Ses tanıma internete ulaşamadı."))
        assertTrue("Sıradaki hamle" in page.texts())
    }

    /** Gerçek Stockfish ile: puan her hamlede, yanlış yalnız oyuncunun hamlesinde söylenir. */
    @Test
    fun savedGameIsAnalysed() {
        val stockfish = System.getenv("STOCKFISH")
        assumeTrue("STOCKFISH verilmedi", stockfish != null)
        ReplayActivity.createEngine = { StockfishProcess(stockfish!!.split(" ")) }
        app.archive.save(FinishedGame(Side.WHITE, 2, listOf("f2f3", "e7e5", "g2g4", "d8h4"), "Mat oldun, oyunu Stockfish kazandı.", "a"))
        val game = open<ReplayActivity>(Intent().putExtra("id", "a")).get()
        game.press("Analiz et")
        val controller = open<ReplayActivity>(shadowOf(game).nextStartedActivity)
        val page = controller.get()
        voiceReady()
        assertEquals("Oyun 1 analizi", page.title)
        assertFalse("Analiz et" in page.texts())
        fun press(title: String): String {
            val before = spoken().size
            page.press(title)
            val end = System.nanoTime() + 20_000_000_000
            while (spoken().size == before) {
                check(System.nanoTime() < end) { "puan gelmedi" }
                Thread.sleep(20)
                shadowOf(Looper.getMainLooper()).idle()
            }
            return spoken().last()
        }
        val score = "(artı |eksi )?\\d+,\\d"
        val first = press("Sıradaki hamle")
        assertTrue(first, Regex("1\\. hamle\\. Beyaz: Piyon Fatsa üç, $score\\. (Bu .*)?Siyah: Piyon Edirne beş, $score\\.").matches(first))
        val second = press("Sıradaki hamle")
        assertTrue(second, second.startsWith("2. hamle. Beyaz: Piyon Giresun dört, siyah 1 hamlede mat ediyor. Bu ciddi bir hataydı. Daha iyisi: "))
        assertTrue(second, second.endsWith("Siyah: Vezir Hatay dört, şah mat. Mat oldun, oyunu Stockfish kazandı."))
        assertTrue(second in page.texts().map { it.replace("+", "artı ").replace("−", "eksi ") })
        controller.pause().stop().destroy()
    }
}
