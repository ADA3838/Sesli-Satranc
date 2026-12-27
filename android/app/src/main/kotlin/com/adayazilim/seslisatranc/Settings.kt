package com.adayazilim.seslisatranc

import android.content.Context
import android.content.SharedPreferences
import satranc.SavedGame

/** Ayarlar ekranındaki seçimler ve uygulamanın hatırladıkları. Yeni oyun seçimleri de aynı dosyadadır. */
class Settings(context: Context) {
    val file: SharedPreferences = context.getSharedPreferences("ayarlar", Context.MODE_PRIVATE)

    var speed: SpeechSpeed
        get() = SpeechSpeed.entries.firstOrNull { it.name == file.getString("speed", null) } ?: SpeechSpeed.NORMAL
        set(value) = file.edit().putString("speed", value.name).apply()

    /** Mikrofon açıldı, kapandı, anlaşılmadı sesleri. */
    var hasSignals: Boolean
        get() = file.getBoolean("signals", true)
        set(value) = file.edit().putBoolean("signals", value).apply()

    var hasVibration: Boolean
        get() = file.getBoolean("vibration", true)
        set(value) = file.edit().putBoolean("vibration", value).apply()

    var hasSeenIntro: Boolean
        get() = file.getBoolean("introSeen", false)
        set(value) = file.edit().putBoolean("introSeen", value).apply()

    var savedGame: SavedGame?
        get() = file.getString("game", null)?.let(SavedGame::decode)
        set(value) = file.edit().putString("game", value?.encoded()).apply()

    /** Mağazaya ulaşılamadığında en son öğrenilen geçerlidir. */
    var wasSubscribed: Boolean
        get() = file.getBoolean("subscribed", false)
        set(value) = file.edit().putBoolean("subscribed", value).apply()

    /** Girilen geçerli giriş kodunun özeti; bkz. [CodeStore]. */
    var codeHash: String?
        get() = file.getString("codeHash", null)
        set(value) = file.edit().putString("codeHash", value).apply()
}

enum class SpeechSpeed(val title: String, val rate: Float) {
    VERY_SLOW("Çok yavaş", 0.7f), SLOW("Yavaş", 0.85f), NORMAL("Normal", 1f), FAST("Hızlı", 1.3f),
    VERY_FAST("Çok hızlı", 1.7f),
}
