package com.adayazilim.seslisatranc

import java.security.MessageDigest

/**
 * Google Play'in inceleyicisi satın alma yapamaz; verilen giriş koduyla abonelere açık bölümü görür.
 * Burada kodun kendisi değil yalnız özeti durur: kod rastgele 20 harf ve rakam olduğu için özetten bulunamaz.
 * Kod değişince [HASH] de değişir ve eski kodla açılmış telefonlar kendiliğinden kapanır.
 */
class CodeStore(
    private val inner: Store,
    private val settings: Settings,
    private val hash: String = HASH,
) : Store by inner {
    override val isOpenByCode get() = settings.codeHash == hash

    override val state get() = if (isOpenByCode) Store.State.ACTIVE else inner.state

    override fun refresh(done: (Boolean?) -> Unit) = inner.refresh { done(if (isOpenByCode) true else it) }

    override fun openWithCode(code: String): Boolean {
        val entered = digest(code)
        if (entered != hash) return false
        settings.codeHash = entered
        onChange()
        return true
    }

    override fun forgetCode() {
        settings.codeHash = null
        onChange()
    }

    companion object {
        private const val HASH = "ffdddae81a7777b1307ff5ed1c6cad980e628ad7fba4e0f8794d3a13524f39f8"

        /** Boşluk, tire ve küçük harf fark etmez. */
        fun digest(code: String): String {
            val plain = code.uppercase(java.util.Locale.ROOT).filter { it in 'A'..'Z' || it in '0'..'9' }
            return MessageDigest.getInstance("SHA-256").digest(plain.toByteArray()).joinToString("") { "%02x".format(it) }
        }
    }
}
