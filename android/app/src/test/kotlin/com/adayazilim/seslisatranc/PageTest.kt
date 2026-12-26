package com.adayazilim.seslisatranc

import android.Manifest
import android.app.Activity
import android.content.Intent
import android.os.Looper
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
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import org.robolectric.shadows.ShadowTextToSpeech
import satranc.Delivery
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
}
