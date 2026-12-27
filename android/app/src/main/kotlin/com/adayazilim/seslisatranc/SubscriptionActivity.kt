package com.adayazilim.seslisatranc

import android.app.AlertDialog
import android.text.InputType
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.TextView

/** Aboneliğin ne açtığı, ücreti ve denemesi. Fiyat hep mağazadan gelir; satın almadan önce okunur. */
class SubscriptionActivity : Page() {
    private val speaker by lazy { Speaker(this, app.settings) }
    private var isReady = false
    private var message = ""
    private val refill = { fill() }
    private lateinit var status: TextView

    override fun build() {
        val store = app.store
        val offer = store.offer
        title("Abonelik")
        if (store.isOpenByCode) {
            paragraph("Giriş koduyla açık, her şeyi kullanabilirsin. Senden ücret alınmaz.")
        } else if (store.state == Store.State.ACTIVE) {
            paragraph("Aboneliğin açık, her şeyi kullanabilirsin.")
        } else {
            paragraph("Abonelikle sekiz seviyede dilediğin kadar oynar, en iyi hamleleri, puanı ve hatalarını dinler, oyunlarını incelersin.")
        }
        status = paragraph(message)
        status.accessibilityLiveRegion = android.view.View.ACCESSIBILITY_LIVE_REGION_POLITE
        status.visibility = if (message.isEmpty()) android.view.View.GONE else android.view.View.VISIBLE
        if (store.state != Store.State.ACTIVE) {
            if (offer == null) {
                paragraph("Fiyat Google Play'den alınıyor. Gelmezse internetini denetle.")
                button("Fiyatı yeniden sor") { store.refresh() }
            } else {
                paragraph(offer.sentence)
                paragraph("Google Play hesabından istediğin an iptal edebilirsin.")
                // Ücret düğmenin adında da söylenir: yalnız düğmeye gelen kişi de duyar.
                mainButton(offer.buttonTitle) { store.buy(this, ::tell) }.contentDescription =
                    "${offer.buttonTitle}. ${offer.sentence}"
            }
        }
        if (!hasScreenReader) button("Yeniden oku", ::read)
        if (store.isOpenByCode) {
            button("Giriş kodunu kaldır") {
                store.forgetCode()
                tell("Giriş kodu kaldırıldı.")
            }
        } else button("Daha önce abone oldum, geri yükle") {
            store.refresh { found ->
                tell(
                    when (found) {
                        true -> PlayStore.STARTED
                        false -> "Bu Google hesabında açık bir abonelik bulunamadı."
                        null -> PlayStore.UNREACHABLE
                    },
                )
            }
        }
        button("Aboneliği yönet ya da iptal et") { openLink(Links.subscriptions(this)) }
        button("Abonelik koşulları") { TextActivity.open(this, TextActivity.TERMS) }
        button("Gizlilik") { TextActivity.open(this, TextActivity.PRIVACY) }
        if (store.state != Store.State.ACTIVE) button("Giriş kodu gir", ::askCode)
        backButton()
    }

    override fun onStart() {
        super.onStart()
        app.store.onChange = refill
        app.store.refresh()
        if (isReady) return
        speaker.whenReady {
            isReady = true
            read()
        }
    }

    override fun onStop() {
        speaker.stop()
        if (app.store.onChange == refill) app.store.onChange = {}
        super.onStop()
    }

    override fun onDestroy() {
        speaker.shutdown()
        super.onDestroy()
    }

    private fun read() {
        val offer = app.store.offer
        if (hasScreenReader) return
        speaker.say(
            if (app.store.isOpenByCode) "Giriş koduyla açık." else if (app.store.state == Store.State.ACTIVE) "Aboneliğin açık." else
                "Abonelik. " + (offer?.let { "${it.sentence} İstediğin an iptal edebilirsin." } ?: "Fiyat alınıyor."),
        ) {}
    }

    /** Google Play inceleyicisi için; kodu olmayan kişinin işine yaramaz. */
    private fun askCode() {
        val input = EditText(this).apply {
            hint = "Giriş kodu"
            textSize = 22f
            minimumHeight = dp(56)
            isSingleLine = true
            inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_CAP_CHARACTERS or
                InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS
        }
        AlertDialog.Builder(this)
            .setTitle("Giriş kodu gir")
            .setMessage("Bu kod yalnız uygulamayı inceleyenlere verilir. Tireleri yazman gerekmez.")
            .setView(FrameLayout(this).apply { setPadding(dp(20), 0, dp(20), 0); addView(input) })
            .setNegativeButton("Vazgeç", null)
            .setPositiveButton("Kodu kullan") { _, _ ->
                val isRight = app.store.openWithCode(input.text.toString())
                tell(if (isRight) "Kod kabul edildi. Artık oynayabilirsin." else "Bu kod geçerli değil. Denetleyip yeniden dene.")
            }
            .show()
    }

    private fun tell(text: String?) {
        message = text ?: "Satın alma yapılmadı, senden ücret alınmadı."
        fill()
        if (!hasScreenReader) speaker.say(message) {}
    }
}
