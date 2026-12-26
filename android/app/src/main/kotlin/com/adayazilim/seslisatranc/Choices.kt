package com.adayazilim.seslisatranc

import android.content.SharedPreferences
import satranc.Delivery
import satranc.Preferences
import satranc.SideChoice

/** Yeni oyun ekranındaki seçimler; en son nasıl seçildiyse öyle saklanır. minutes 0: süresiz. */
data class Choices(
    val side: SideChoice = SideChoice.WHITE,
    val level: Int = 1,
    val minutes: Int = 0,
    val increment: Int = 0,
    val preferences: Preferences = Preferences(),
    /** Oyun bitince Oyunlarım'a eklensin mi? */
    val savesGame: Boolean = true,
) {
    fun save(to: SharedPreferences) = to.edit()
        .putString("side", side.name)
        .putInt("level", level)
        .putInt("minutes", minutes)
        .putInt("increment", increment)
        .putString("score", preferences.score.name)
        .putString("bestMoves", preferences.bestMoves.name)
        .putInt("bestCount", preferences.bestCount)
        .putString("opening", preferences.opening.name)
        .putBoolean("confirmsMoves", preferences.confirmsMoves)
        .putBoolean("savesGame", savesGame)
        .apply()

    companion object {
        fun load(from: SharedPreferences): Choices {
            val default = Preferences()
            fun delivery(key: String, other: Delivery) =
                Delivery.entries.firstOrNull { it.name == from.getString(key, null) } ?: other
            return Choices(
                SideChoice.entries.firstOrNull { it.name == from.getString("side", null) } ?: SideChoice.WHITE,
                from.getInt("level", 1).coerceIn(1, 8), from.getInt("minutes", 0), from.getInt("increment", 0),
                Preferences(
                    delivery("score", default.score), delivery("bestMoves", default.bestMoves),
                    from.getInt("bestCount", default.bestCount), delivery("opening", default.opening),
                    from.getBoolean("confirmsMoves", default.confirmsMoves),
                ),
                from.getBoolean("savesGame", true),
            )
        }
    }
}
