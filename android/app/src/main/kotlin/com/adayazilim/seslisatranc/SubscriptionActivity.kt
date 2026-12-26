package com.adayazilim.seslisatranc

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
        if (store.state == Store.State.ACTIVE) {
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
        button("Daha önce abone oldum, geri yükle") {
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
            if (app.store.state == Store.State.ACTIVE) "Aboneliğin açık." else
                "Abonelik. " + (offer?.let { "${it.sentence} İstediğin an iptal edebilirsin." } ?: "Fiyat alınıyor."),
        ) {}
    }

    private fun tell(text: String?) {
        message = text ?: "Satın alma yapılmadı, senden ücret alınmadı."
        fill()
        if (!hasScreenReader) speaker.say(message) {}
    }
}
