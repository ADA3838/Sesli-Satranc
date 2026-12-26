package com.adayazilim.seslisatranc

import android.app.Activity
import android.content.Context
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.Bundle
import android.view.View
import android.view.WindowInsets
import android.view.accessibility.AccessibilityManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView

fun Context.dp(value: Int): Int = (value * resources.displayMetrics.density).toInt()

/** TalkBack ya da benzeri açık mı? Açıksa sayfaları o okur, uygulama üstüne konuşmaz. */
val Context.hasScreenReader: Boolean
    get() = getSystemService(AccessibilityManager::class.java).isTouchExplorationEnabled

/** Alt alta öğelerden oluşan, sistem çubuklarının ve klavyenin altına girmeyen kaydırılan ekran. */
fun Activity.scrolling(column: LinearLayout): ScrollView = ScrollView(this).apply {
    column.setPadding(dp(16), dp(16), dp(16), dp(16))
    addView(column)
    setOnApplyWindowInsetsListener { view, insets ->
        if (Build.VERSION.SDK_INT >= 30) {
            val bars = insets.getInsets(
                WindowInsets.Type.systemBars() or WindowInsets.Type.displayCutout() or WindowInsets.Type.ime(),
            )
            view.setPadding(bars.left, bars.top, bars.right, bars.bottom)
            WindowInsets.CONSUMED
        } else {
            view.onApplyWindowInsets(insets)
        }
    }
}

/** Oyun ekranı dışındaki bütün ekranların ortak yapısı. */
abstract class Page : Activity() {
    protected val app get() = application as App
    protected lateinit var column: LinearLayout
        private set

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        fill()
    }

    /** Ekranı baştan kurar. */
    protected fun fill() {
        column = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        build()
        setContentView(scrolling(column))
    }

    protected abstract fun build()

    protected fun <T : View> add(view: T): T {
        column.addView(
            view,
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT)
                .apply { bottomMargin = dp(12) },
        )
        return view
    }

    /** Ekranın adı; TalkBack ekran açılınca bunu söyler. */
    protected fun title(text: String) {
        title = text
        heading(text, 28f)
    }

    protected fun heading(text: String, size: Float = 22f) = add(
        text(text, size).apply {
            typeface = Typeface.DEFAULT_BOLD
            if (Build.VERSION.SDK_INT >= 28) isAccessibilityHeading = true
        },
    )

    protected fun paragraph(text: String) = add(text(text, 18f))

    private fun text(text: String, size: Float) = TextView(this).apply {
        this.text = text
        textSize = size
        setTextColor(getColor(R.color.yazi))
    }

    protected fun sections(all: List<Texts.Section>) {
        for (section in all) {
            heading(section.title)
            section.lines.forEach(::paragraph)
        }
    }

    protected fun button(title: String, action: () -> Unit) = add(
        Button(this).apply {
            text = title
            textSize = 18f
            isAllCaps = false
            minimumHeight = dp(56)
            setOnClickListener { action() }
        },
    )

    /** Ekranın asıl işini yapan büyük düğme. */
    protected fun mainButton(title: String, action: () -> Unit) = button(title, action).apply {
        textSize = 22f
        typeface = Typeface.DEFAULT_BOLD
        setTextColor(getColor(android.R.color.white))
        setPadding(dp(16), dp(20), dp(16), dp(20))
        background = GradientDrawable().apply {
            cornerRadius = dp(16).toFloat()
            setColor(getColor(R.color.dugme))
        }
    }

    protected fun backButton() = button("Geri") { finish() }
}
