package com.adayazilim.seslisatranc

import android.Manifest
import android.view.accessibility.AccessibilityEvent

/**
 * İlk açılıştaki tanıtım. TalkBack açıksa sayfaları o okur; kapalıysa uygulama kendi sesiyle okur,
 * böylece hiç görmeyen ve TalkBack'i açık olmayan kişi de duyar.
 */
class IntroActivity : Page() {
    private val speaker by lazy { Speaker(this, app.settings) }
    private var isReady = false
    var at = 0
        private set

    override fun build() {
        val page = Texts.intro[at]
        title(page.title)
        page.lines.forEach(::paragraph)
        mainButton(if (at == Texts.intro.lastIndex) "Başla" else "Devam", ::next)
        if (at > 0) button("Önceki sayfa") { show(at - 1) }
        if (!hasScreenReader) button("Yeniden oku", ::read)
        paragraph("${Texts.intro.size} sayfadan ${at + 1}. sayfa").setTextColor(getColor(R.color.ikinci_yazi))
    }

    override fun onStart() {
        super.onStart()
        if (isReady) return read()
        speaker.whenReady {
            isReady = true
            read()
        }
    }

    override fun onStop() {
        speaker.stop()
        super.onStop()
    }

    override fun onDestroy() {
        speaker.shutdown()
        super.onDestroy()
    }

    private fun read() {
        if (hasScreenReader) return
        val page = Texts.intro[at]
        speaker.say((listOf(page.title + ".") + page.lines).joinToString(" ")) {}
    }

    private fun next() {
        speaker.stop()
        val isPermission = at == Texts.intro.lastIndex - 1
        when {
            at == Texts.intro.lastIndex -> {
                app.settings.hasSeenIntro = true
                finish()
            }
            isPermission && !hasMicrophone() -> requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), 1)
            else -> show(at + 1)
        }
    }

    private fun hasMicrophone() =
        checkSelfPermission(Manifest.permission.RECORD_AUDIO) == android.content.pm.PackageManager.PERMISSION_GRANTED

    /** İzin verilse de verilmese de tanıtım sürer: hamle yazarak da oynanır. */
    override fun onRequestPermissionsResult(code: Int, permissions: Array<String>, results: IntArray) {
        super.onRequestPermissionsResult(code, permissions, results)
        if (results.isNotEmpty()) show(at + 1)
    }

    private fun show(page: Int) {
        at = page
        fill()
        // TalkBack yeni sayfanın başından okusun.
        column.getChildAt(0).sendAccessibilityEvent(AccessibilityEvent.TYPE_VIEW_FOCUSED)
        column.getChildAt(0).performAccessibilityAction(
            android.view.accessibility.AccessibilityNodeInfo.ACTION_ACCESSIBILITY_FOCUS, null,
        )
        if (isReady) read()
    }

    /** Tanıtım bitmeden oyuna geçilmez; geri tuşu önceki sayfayı açar, ilk sayfada uygulamadan çıkar. */
    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        if (at > 0) return show(at - 1)
        if (app.settings.hasSeenIntro) finish() else finishAffinity()
    }
}
