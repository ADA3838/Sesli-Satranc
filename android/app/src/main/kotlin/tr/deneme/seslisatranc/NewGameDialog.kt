package tr.deneme.seslisatranc

import android.app.AlertDialog
import android.content.Context
import android.view.View
import android.widget.AdapterView
import android.widget.ArrayAdapter
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.Spinner
import android.widget.TextView
import satranc.Phrases

/** Renk, seviye ve süre seçimi. Seçilenler sesle söylenmiş gibi oyuna gönderilir. */
object NewGameDialog {
    private val sides = listOf("beyaz", "siyah", "rastgele")
    private val minutes = listOf(0, 3, 5, 10, 15, 30, 60)
    private val increments = listOf(0, 2, 3, 5, 10, 30)

    fun show(context: Context, level: Int, start: (String) -> Unit): AlertDialog {
        val padding = (20 * context.resources.displayMetrics.density).toInt()
        val form = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(padding, padding / 2, padding, 0)
        }

        fun picker(label: String, options: List<String>): Pair<TextView, Spinner> {
            val spinner = Spinner(context).apply {
                id = View.generateViewId()
                adapter = ArrayAdapter(context, android.R.layout.simple_spinner_item, options)
                    .apply { setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item) }
                minimumHeight = (56 * context.resources.displayMetrics.density).toInt()
            }
            val title = TextView(context).apply {
                text = label
                textSize = 18f
                labelFor = spinner.id
            }
            form.addView(title)
            form.addView(spinner)
            return title to spinner
        }

        val (_, side) = picker("Renk", sides.map(Phrases::capitalized))
        val (_, levels) = picker(
            "Seviye", (1..8).map { if (it == 1) "1, en kolay" else if (it == 8) "8, en zor" else "$it" },
        )
        levels.setSelection(level - 1)
        val (_, time) = picker("Süre", minutes.map { if (it == 0) "Süresiz" else "$it dakika" })
        val (extraTitle, extra) = picker("Hamle başına ek", increments.map { if (it == 0) "Yok" else "$it saniye" })

        fun showExtra(isTimed: Boolean) {
            val visibility = if (isTimed) View.VISIBLE else View.GONE
            extraTitle.visibility = visibility
            extra.visibility = visibility
        }
        showExtra(false)
        time.onItemSelectedListener = object : AdapterView.OnItemSelectedListener {
            override fun onItemSelected(parent: AdapterView<*>?, view: View?, at: Int, id: Long) = showExtra(at > 0)
            override fun onNothingSelected(parent: AdapterView<*>?) = Unit
        }

        return AlertDialog.Builder(context)
            .setTitle("Yeni oyun")
            .setView(ScrollView(context).apply { addView(form) })
            .setNegativeButton("Vazgeç", null)
            .setPositiveButton("Oyunu başlat") { _, _ ->
                val chosen = minutes[time.selectedItemPosition]
                val clock = if (chosen == 0) "süresiz"
                else "$chosen dakika artı ${increments[extra.selectedItemPosition]} saniye"
                start("yeni oyun, seviye ${levels.selectedItemPosition + 1}, ${sides[side.selectedItemPosition]}, $clock")
            }
            .show()
    }
}
