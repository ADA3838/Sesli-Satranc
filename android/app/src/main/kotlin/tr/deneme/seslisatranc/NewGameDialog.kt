package tr.deneme.seslisatranc

import android.app.AlertDialog
import android.content.Context
import android.os.Build
import android.os.Bundle
import android.view.View
import android.view.accessibility.AccessibilityNodeInfo
import android.widget.AdapterView
import android.widget.ArrayAdapter
import android.widget.CheckBox
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.SeekBar
import android.widget.Spinner
import android.widget.TextView
import satranc.Delivery
import satranc.Preferences
import satranc.SideChoice

/** Yeni oyunun ayarları; en son seçilenler hazır gelir. */
object NewGameDialog {
    fun show(context: Context, last: Choices, start: (Choices) -> Unit): AlertDialog {
        fun dp(value: Int) = (value * context.resources.displayMetrics.density).toInt()
        val form = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(20), dp(10), dp(20), 0)
        }

        class Row<T>(label: String, private val options: List<T>, chosen: T, title: (T) -> String) {
            val spinner = Spinner(context).apply {
                id = View.generateViewId()
                adapter = ArrayAdapter(context, android.R.layout.simple_spinner_item, options.map(title))
                    .apply { setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item) }
                setSelection(maxOf(0, options.indexOf(chosen)))
                minimumHeight = dp(56)
            }
            private val name = TextView(context).apply {
                text = label
                textSize = 18f
                labelFor = spinner.id
            }
            val value get() = options[spinner.selectedItemPosition]

            init {
                form.addView(name)
                form.addView(spinner)
            }

            fun show(isVisible: Boolean) {
                name.visibility = if (isVisible) View.VISIBLE else View.GONE
                spinner.visibility = name.visibility
            }

            fun onChange(action: (T) -> Unit) {
                action(value)
                spinner.onItemSelectedListener = object : AdapterView.OnItemSelectedListener {
                    override fun onItemSelected(parent: AdapterView<*>?, view: View?, at: Int, id: Long) =
                        action(options[at])
                    override fun onNothingSelected(parent: AdapterView<*>?) = Unit
                }
            }
        }

        /** Sesle "yedi dakika" gibi listede olmayan bir süre seçilmiş olabilir. */
        fun options(chosen: Int, vararg usual: Int) = (usual.toList() + chosen).distinct().sorted()

        val side = Row("Renk", SideChoice.entries, last.side) {
            when (it) {
                SideChoice.WHITE -> "Beyaz"
                SideChoice.BLACK -> "Siyah"
                SideChoice.RANDOM -> "Rastgele"
            }
        }
        val level = Row("Seviye", (1..8).toList(), last.level) {
            if (it == 1) "1, en kolay" else if (it == 8) "8, en zor" else "$it"
        }
        val minutes = Row("Süre", options(last.minutes, 0, 3, 5, 10, 15, 30, 60), last.minutes) {
            if (it == 0) "Süresiz" else "$it dakika"
        }
        val increment = Row("Hamle başına ek", options(last.increment, 0, 2, 3, 5, 10, 30), last.increment) {
            if (it == 0) "Yok" else "$it saniye"
        }
        minutes.onChange { increment.show(it > 0) }

        form.addView(
            TextView(context).apply {
                text = "Her hamleden sonra"
                textSize = 20f
                setPadding(0, dp(12), 0, dp(4))
                if (Build.VERSION.SDK_INT >= 28) isAccessibilityHeading = true
            },
        )
        fun delivery(label: String, chosen: Delivery) =
            Row(label, Delivery.entries, chosen) { it.title }.also { makeAdjustable(it.spinner, label) }
        val score = delivery("Artı eksi puanı", last.preferences.score)
        val bestMoves = delivery("En iyi hamleler", last.preferences.bestMoves)
        val bestCount = Row("Kaç hamle", listOf(3, 5), last.preferences.bestCount) { "En iyi $it hamle" }
        bestMoves.onChange { bestCount.show(it != Delivery.OFF) }
        val opening = delivery("Açılış adı", last.preferences.opening)
        val confirms = CheckBox(context).apply {
            text = "Hamlemi oynamadan önce sor"
            textSize = 18f
            minimumHeight = dp(56)
            isChecked = last.preferences.confirmsMoves
        }
        form.addView(confirms)

        return AlertDialog.Builder(context)
            .setTitle("Yeni oyun")
            .setView(ScrollView(context).apply { addView(form) })
            .setNegativeButton("Vazgeç", null)
            .setPositiveButton("Oyunu başlat") { _, _ ->
                start(
                    Choices(
                        side.value, level.value, minutes.value, increment.value,
                        Preferences(
                            score.value, bestMoves.value, bestCount.value, opening.value, confirms.isChecked,
                        ),
                    ),
                )
            }
            .show()
    }

    /** TalkBack'te satırın üstünde yukarı ya da aşağı kaydırınca seçim değişir, çift dokununca liste açılır. */
    private fun makeAdjustable(spinner: Spinner, label: String) {
        spinner.accessibilityDelegate = object : View.AccessibilityDelegate() {
            override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfo) {
                super.onInitializeAccessibilityNodeInfo(host, info)
                val value = spinner.selectedItem.toString()
                info.className = SeekBar::class.java.name
                if (Build.VERSION.SDK_INT >= 30) {
                    info.contentDescription = label
                    info.stateDescription = value
                } else {
                    info.contentDescription = "$label, $value"
                }
                if (spinner.selectedItemPosition < spinner.count - 1) {
                    info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD)
                }
                if (spinner.selectedItemPosition > 0) {
                    info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD)
                }
            }

            override fun performAccessibilityAction(host: View, action: Int, args: Bundle?): Boolean {
                val step = when (action) {
                    AccessibilityNodeInfo.ACTION_SCROLL_FORWARD -> 1
                    AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD -> -1
                    else -> return super.performAccessibilityAction(host, action, args)
                }
                val next = spinner.selectedItemPosition + step
                if (next !in 0 until spinner.count) return false
                spinner.setSelection(next)
                @Suppress("DEPRECATION")
                if (Build.VERSION.SDK_INT < 30) spinner.announceForAccessibility(spinner.selectedItem.toString())
                return true
            }
        }
    }
}
