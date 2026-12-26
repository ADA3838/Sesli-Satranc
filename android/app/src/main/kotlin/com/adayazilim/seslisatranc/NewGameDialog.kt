package com.adayazilim.seslisatranc

import android.app.AlertDialog
import android.content.Context
import android.widget.CheckBox
import android.widget.LinearLayout
import android.widget.ScrollView
import satranc.SideChoice

/** Yeni oyunun ayarları; en son seçilenler hazır gelir. */
object NewGameDialog {
    fun show(context: Context, last: Choices, start: (Choices) -> Unit): AlertDialog {
        val form = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(context.dp(20), context.dp(10), context.dp(20), 0)
        }

        /** Sesle "yedi dakika" gibi listede olmayan bir süre seçilmiş olabilir. */
        fun options(chosen: Int, vararg usual: Int) = (usual.toList() + chosen).distinct().sorted()

        val side = Row(form, "Renk", SideChoice.entries, last.side) {
            when (it) {
                SideChoice.WHITE -> "Beyaz"
                SideChoice.BLACK -> "Siyah"
                SideChoice.RANDOM -> "Rastgele"
            }
        }
        val level = Row(form, "Seviye", (1..8).toList(), last.level) {
            if (it == 1) "1, en kolay" else if (it == 8) "8, en zor" else "$it"
        }
        val minutes = Row(form, "Süre", options(last.minutes, 0, 3, 5, 10, 15, 30, 60), last.minutes) {
            if (it == 0) "Süresiz" else "$it dakika"
        }
        val increment = Row(form, "Hamle başına ek", options(last.increment, 0, 2, 3, 5, 10, 30), last.increment) {
            if (it == 0) "Yok" else "$it saniye"
        }
        minutes.onChange { increment.show(it > 0) }
        val saves = CheckBox(context).apply {
            text = "Biten oyunu kaydet"
            textSize = 18f
            minimumHeight = context.dp(56)
            isChecked = last.savesGame
        }
        form.addView(saves)
        val preferences = PreferenceRows(form, last.preferences)

        return AlertDialog.Builder(context)
            .setTitle("Yeni oyun")
            .setView(ScrollView(context).apply { addView(form) })
            .setNegativeButton("Vazgeç", null)
            .setPositiveButton("Oyunu başlat") { _, _ ->
                start(Choices(side.value, level.value, minutes.value, increment.value, preferences.value, saves.isChecked))
            }
            .show()
    }
}
