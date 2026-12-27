package com.adayazilim.seslisatranc

import android.app.Activity
import android.app.Application
import android.content.pm.ApplicationInfo
import satranc.GameArchive
import java.io.File

/** Mağazadaki abonelik; yalnız ana iş parçacığından kullanılır. */
interface Store {
    enum class State { UNKNOWN, ACTIVE, NONE }

    val state: State

    /** Fiyat; mağazadan henüz alınamadıysa null. */
    val offer: Offer?

    /** Durum ya da fiyat değişince çağrılır. */
    var onChange: () -> Unit

    /** Durumu ve fiyatı yeniden sorar. done: abonelik bulundu mu; null: mağazaya ulaşılamadı. */
    fun refresh(done: (Boolean?) -> Unit = {})

    /** Mağazanın onay ekranını açar. done kişiye söylenecek sonuçla çağrılır; vazgeçildiyse null. */
    fun buy(activity: Activity, done: (String?) -> Unit)

    /** Abonelik satın almayla değil, giriş koduyla mı açık? */
    val isOpenByCode: Boolean get() = false

    /** Kod doğruysa her şeyi açar. */
    fun openWithCode(code: String): Boolean = false

    /** Giriş kodunu unutur; bundan sonra yine mağazadaki abonelik geçerlidir. */
    fun forgetCode() = Unit
}

/** price: "₺49,99" gibi mağazanın yazdığı fiyat. period ve trial: "P1M" gibi süreler; trial hak yoksa null. */
data class Offer(val price: String, val period: String, val trial: String?) {
    /** "İlk ay ücretsiz. Sonra ayda 49,99 TL, iptal etmezsen kendiliğinden yenilenir." */
    val sentence: String
        get() {
            val every = when (period) {
                "P1M" -> "ayda"
                "P1Y" -> "yılda"
                "P1W" -> "haftada"
                else -> "her ${length(period)} için"
            }
            val cost = "$every ${readable(price)}, iptal etmezsen kendiliğinden yenilenir."
            return if (trial == null) "Ücreti $cost" else "${first(trial)} ücretsiz. Sonra $cost"
        }

    val buttonTitle: String
        get() = if (trial == null) "Aboneliği başlat" else "${first(trial)} ücretsiz dene"

    /** "P1M" → "İlk ay", "P2W" → "İlk 14 gün" */
    private fun first(iso: String) = "İlk ${length(iso).removePrefix("1 ")}"

    companion object {
        /** "₺49,99" sesle okunabilsin diye "49,99 TL" olur. */
        fun readable(price: String): String =
            if ("₺" in price) price.replace("₺", "").trim { it.isWhitespace() || it == '\u00A0' } + " TL" else price

        /** "P1M" → "1 ay", "P4W2D" → "30 gün" */
        fun length(iso: String): String {
            fun count(unit: Char) = Regex("(\\d+)$unit").find(iso)?.groupValues?.get(1)?.toInt() ?: 0
            val days = count('W') * 7 + count('D')
            val parts = listOf(count('Y') to "yıl", count('M') to "ay", days to "gün").filter { it.first > 0 }
            return parts.joinToString(" ") { "${it.first} ${it.second}" }
        }
    }
}

class App : Application() {
    val settings by lazy { Settings(this) }
    val store by lazy { createStore(this) }
    val archive by lazy { GameArchive(File(filesDir, "oyunlar.txt")) }

    companion object {
        /** Deneme sürümünde mağaza yoktur, her şey açıktır. Testler başka bir mağaza verebilir. */
        var createStore: (App) -> Store = {
            val isTrialBuild = it.applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE != 0
            if (isTrialBuild) OpenStore() else CodeStore(PlayStore(it, it.settings), it.settings)
        }
    }
}

/** Geliştirme sürümünde: abonelik var sayılır, fiyat örnektir. */
class OpenStore : Store {
    override val state = Store.State.ACTIVE
    override val offer = Offer("₺49,99", "P1M", "P1M")
    override var onChange: () -> Unit = {}
    override fun refresh(done: (Boolean?) -> Unit) = done(true)
    override fun buy(activity: Activity, done: (String?) -> Unit) = done("Bu bir deneme sürümü, satın alma yok.")
}
