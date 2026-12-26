package com.adayazilim.seslisatranc

import android.content.Context
import android.os.Build
import android.os.Bundle
import android.view.View
import android.view.accessibility.AccessibilityNodeInfo
import android.widget.AdapterView
import android.widget.ArrayAdapter
import android.widget.CheckBox
import android.widget.LinearLayout
import android.widget.SeekBar
import android.widget.Spinner
import android.widget.TextView
import satranc.Delivery
import satranc.Preferences

/** Adı ve seçenekleri olan bir satır; Yeni oyun ve Ayarlar ekranları kullanır. */
class Row<T>(private val form: LinearLayout, label: String, private val options: List<T>, chosen: T, title: (T) -> String) {
    private val context: Context = form.context
    val spinner = Spinner(context).apply {
        id = View.generateViewId()
        adapter = object : ArrayAdapter<String>(context, android.R.layout.simple_spinner_item, options.map(title)) {
            override fun getView(at: Int, old: View?, parent: android.view.ViewGroup): View =
                super.getView(at, old, parent).also { (it as TextView).textSize = 18f }
        }
            .apply { setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item) }
        setSelection(maxOf(0, options.indexOf(chosen)))
        minimumHeight = context.dp(56)
    }
    private val name = TextView(context).apply {
        text = label
        textSize = 18f
        setTextColor(context.getColor(R.color.yazi))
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

    /** Hemen bir kez, sonra her değişiklikte çağrılır. */
    fun onChange(action: (T) -> Unit) {
        action(value)
        spinner.onItemSelectedListener = object : AdapterView.OnItemSelectedListener {
            override fun onItemSelected(parent: AdapterView<*>?, view: View?, at: Int, id: Long) = action(options[at])
            override fun onNothingSelected(parent: AdapterView<*>?) = Unit
        }
    }
}

/** "Her hamleden sonra" bölümü: puan, en iyi hamleler, açılış adı ve hamle onayı. */
class PreferenceRows(form: LinearLayout, chosen: Preferences, private val onChange: () -> Unit = {}) {
    private val context = form.context
    private val score: Row<Delivery>
    private val bestMoves: Row<Delivery>
    private val bestCount: Row<Int>
    private val opening: Row<Delivery>
    private val confirms: CheckBox

    val value
        get() = Preferences(score.value, bestMoves.value, bestCount.value, opening.value, confirms.isChecked)

    init {
        form.addView(
            TextView(context).apply {
                text = "Her hamleden sonra"
                textSize = 22f
                typeface = android.graphics.Typeface.DEFAULT_BOLD
                setTextColor(context.getColor(R.color.yazi))
                setPadding(0, context.dp(12), 0, context.dp(4))
                if (Build.VERSION.SDK_INT >= 28) isAccessibilityHeading = true
            },
        )
        fun delivery(label: String, chosen: Delivery) =
            Row(form, label, Delivery.entries, chosen) { it.title }.also { makeAdjustable(it.spinner, label) }
        score = delivery("Artı eksi puanı", chosen.score)
        bestMoves = delivery("En iyi hamleler", chosen.bestMoves)
        bestCount = Row(form, "Kaç hamle", listOf(3, 5), chosen.bestCount) { "En iyi $it hamle" }
        opening = delivery("Açılış adı", chosen.opening)
        confirms = CheckBox(context).apply {
            text = "Hamlemi oynamadan önce sor"
            textSize = 18f
            minimumHeight = context.dp(56)
            isChecked = chosen.confirmsMoves
        }
        form.addView(confirms)
        score.onChange { onChange() }
        bestMoves.onChange {
            bestCount.show(it != Delivery.OFF)
            onChange()
        }
        bestCount.onChange { onChange() }
        opening.onChange { onChange() }
        confirms.setOnCheckedChangeListener { _, _ -> onChange() }
    }
}

/** TalkBack'te satırın üstünde yukarı ya da aşağı kaydırınca seçim değişir, çift dokununca liste açılır. */
fun makeAdjustable(spinner: Spinner, label: String) {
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
