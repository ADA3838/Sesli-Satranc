package com.adayazilim.seslisatranc

import android.app.Activity
import android.app.AlertDialog
import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.net.Uri

/** Yayınlanınca doldurulacak adresler; boş olanın düğmesi görünmez. */
object Links {
    const val SOURCE = ""
    const val PRIVACY = ""
    fun store(context: Context) = "https://play.google.com/store/apps/details?id=${context.packageName}"
    fun subscriptions(context: Context) =
        "https://play.google.com/store/account/subscriptions?sku=${PlayStore.PRODUCT}&package=${context.packageName}"
}

/** Açacak uygulama yoksa false. */
fun Activity.open(intent: Intent): Boolean = try {
    startActivity(intent)
    true
} catch (_: ActivityNotFoundException) {
    false
}

fun Activity.openLink(address: String): Boolean = open(Intent(Intent.ACTION_VIEW, Uri.parse(address)))

/** Oyun dışındaki her şeyin listesi. */
class MenuActivity : Page() {
    override fun build() {
        title("Menü")
        button("Abonelik") { startActivity(Intent(this, SubscriptionActivity::class.java)) }
        button("Uygulamayı paylaş", ::share)
        button("Google Play'de puan ver") { openLink(Links.store(this)) }
        button("Bize yaz", ::write)
        button("Tanıtımı yeniden göster") { startActivity(Intent(this, IntroActivity::class.java)) }
        button("Gizlilik") { TextActivity.open(this, TextActivity.PRIVACY) }
        button("Abonelik koşulları") { TextActivity.open(this, TextActivity.TERMS) }
        button("Hakkında ve lisanslar") { TextActivity.open(this, TextActivity.ABOUT) }
        backButton()
    }

    private fun share() {
        val text = "Sesli Satranç: Stockfish'e karşı konuşarak satranç oyna. Görme engelli oyuncular için hazırlandı. " +
            Links.store(this)
        open(Intent.createChooser(Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, text), "Uygulamayı paylaş"))
    }

    private fun write() {
        val version = packageManager.getPackageInfo(packageName, 0).versionName
        val mail = Intent(Intent.ACTION_SENDTO, Uri.parse("mailto:${Texts.EMAIL}"))
            .putExtra(Intent.EXTRA_SUBJECT, "Sesli Satranç $version, Android ${android.os.Build.VERSION.RELEASE}")
        if (open(mail)) return
        AlertDialog.Builder(this)
            .setTitle("Bize yaz")
            .setMessage("Telefonunda e-posta uygulaması bulunamadı. Adresimiz: ${Texts.EMAIL}")
            .setPositiveButton("Adresi kopyala") { _, _ ->
                getSystemService(ClipboardManager::class.java)
                    .setPrimaryClip(ClipData.newPlainText("E-posta", Texts.EMAIL))
            }
            .setNegativeButton("Kapat", null)
            .show()
    }
}

/** Yardım, gizlilik, koşullar, hakkında ve lisans: yalnız okunan ekranlar. */
class TextActivity : Page() {
    override fun build() {
        when (intent.getStringExtra(TOPIC)) {
            HELP -> {
                title("Nasıl oynanır")
                sections(Texts.help)
            }
            PRIVACY -> {
                title("Gizlilik")
                sections(Texts.privacy)
                if (Links.PRIVACY.isNotEmpty()) button("İnternette aç") { openLink(Links.PRIVACY) }
            }
            TERMS -> {
                title("Abonelik koşulları")
                sections(Texts.terms)
            }
            ABOUT -> {
                title("Hakkında ve lisanslar")
                sections(Texts.about)
                paragraph("Sürüm ${packageManager.getPackageInfo(packageName, 0).versionName}")
                if (Links.SOURCE.isNotEmpty()) button("Kaynak kodunu aç") { openLink(Links.SOURCE) }
                button("GPLv3 lisansının tamamı (İngilizce)") { open(this, LICENCE) }
            }
            LICENCE -> {
                title("GPLv3 lisansı")
                val all = resources.openRawResource(R.raw.gpl3).bufferedReader().use { it.readText() }
                all.split(Regex("\n\\s*\n")).map { it.trim().replace(Regex("\\s+"), " ") }.filter { it.isNotEmpty() }
                    .forEach { paragraph(it).textLocale = java.util.Locale.ENGLISH }
            }
        }
        backButton()
    }

    companion object {
        private const val TOPIC = "topic"
        const val HELP = "help"
        const val PRIVACY = "privacy"
        const val TERMS = "terms"
        const val ABOUT = "about"
        const val LICENCE = "licence"

        fun open(from: Activity, topic: String) =
            from.startActivity(Intent(from, TextActivity::class.java).putExtra(TOPIC, topic))
    }
}
