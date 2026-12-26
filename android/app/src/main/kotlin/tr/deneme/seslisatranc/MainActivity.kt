package tr.deneme.seslisatranc

import android.Manifest
import android.app.Activity
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.media.AudioManager
import android.media.session.MediaSession
import android.media.session.PlaybackState
import android.os.Build
import android.os.Bundle
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.view.WindowInsets
import android.view.accessibility.AccessibilityNodeInfo
import android.view.inputmethod.EditorInfo
import android.widget.Button
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView

class MainActivity : Activity() {
    lateinit var model: AppModel
        private set
    private lateinit var media: MediaSession

    lateinit var talk: Button
        private set
    lateinit var answer: TextView
        private set
    lateinit var input: EditText
        private set
    private lateinit var heard: TextView
    private lateinit var details: TextView
    private lateinit var clock: TextView
    private lateinit var board: BoardView
    private lateinit var gameButtons: LinearLayout
    private lateinit var analysisButtons: LinearLayout

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Ses düğmeleri uygulamanın sesini ayarlasın.
        volumeControlStream = AudioManager.STREAM_MUSIC
        setContentView(content())
        model = createModel(this)
        model.onChange = ::render
        model.onSilentText = {
            @Suppress("DEPRECATION")
            answer.announceForAccessibility(it)
        }
        media = mediaSession()
        render()
    }

    override fun onStart() {
        super.onStart()
        media.isActive = true
        model.resume()
    }

    override fun onStop() {
        media.isActive = false
        model.pause()
        super.onStop()
    }

    override fun onDestroy() {
        media.release()
        model.close()
        super.onDestroy()
    }

    // Konuşma

    private fun startTalking() {
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED) {
            model.talk()
        } else if (model.state != AppModel.State.THINKING) {
            requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), 1)
        }
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<String>, results: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, results)
        when (results.firstOrNull()) {
            PackageManager.PERMISSION_GRANTED -> model.talk()
            PackageManager.PERMISSION_DENIED -> model.microphoneRefused()
        }
    }

    /**
     * TalkBack'te iki parmakla çift dokunma "medyayı başlat ya da durdur" demektir ve öndeki medya oturumuna gelir;
     * burada ekranın her yerinden mikrofonu açar. Kulaklığın düğmesi de aynı işi görür.
     */
    private fun mediaSession() = MediaSession(this, "SesliSatranc").apply {
        setPlaybackState(
            PlaybackState.Builder()
                .setActions(PlaybackState.ACTION_PLAY or PlaybackState.ACTION_PAUSE or PlaybackState.ACTION_PLAY_PAUSE)
                .setState(PlaybackState.STATE_PAUSED, 0, 1f)
                .build(),
        )
        setCallback(mediaButtons)
    }

    internal val mediaButtons = object : MediaSession.Callback() {
        override fun onMediaButtonEvent(intent: Intent): Boolean {
            @Suppress("DEPRECATION") // Yenisi Android 13 ister.
            val key = intent.getParcelableExtra<KeyEvent>(Intent.EXTRA_KEY_EVENT) ?: return false
            if (key.keyCode !in talkKeys) return super.onMediaButtonEvent(intent)
            if (key.action == KeyEvent.ACTION_DOWN && key.repeatCount == 0) startTalking()
            return true
        }
    }

    // Ekran

    private fun dp(value: Int) = (value * resources.displayMetrics.density).toInt()

    private fun content(): View {
        val column = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(16), dp(16), dp(16), dp(16))
        }
        fun add(view: View, height: Int = LinearLayout.LayoutParams.WRAP_CONTENT) = column.addView(
            view,
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, height).apply { bottomMargin = dp(16) },
        )

        talk = Button(this).apply {
            textSize = 34f
            typeface = Typeface.DEFAULT_BOLD
            isAllCaps = false
            setTextColor(Color.WHITE)
            // Adı değişmez: TalkBack yeni adı okuyup mikrofona karışmasın.
            contentDescription = "Konuş"
            accessibilityDelegate = object : View.AccessibilityDelegate() {
                override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfo) {
                    super.onInitializeAccessibilityNodeInfo(host, info)
                    info.addAction(
                        AccessibilityNodeInfo.AccessibilityAction(
                            AccessibilityNodeInfo.ACTION_CLICK, "hamleni söylemek",
                        ),
                    )
                }
            }
            setOnClickListener { startTalking() }
        }
        add(talk, dp(220))

        heard = text(16f, Color.DKGRAY)
        add(heard)
        answer = text(22f, Color.BLACK)
        add(answer)
        details = text(20f, Color.BLACK)
        add(details)

        gameButtons = row(
            "Yeni oyun" to { NewGameDialog.show(this, model.choices, model::newGame) },
            "Analiz" to { model.send("analiz") },
            "Oyunu bitir" to { model.send("oyunu bitir") },
        )
        add(gameButtons)
        analysisButtons = row(
            "Geri" to { model.send("geri") },
            "İleri" to { model.send("ileri") },
            "Oyuna dön" to { model.send("oyuna dön") },
        )
        add(analysisButtons)

        clock = text(28f, Color.BLACK)
        add(clock)

        input = EditText(this).apply {
            hint = "Ya da buraya yaz, örneğin At Fatsa üç"
            isSingleLine = true
            imeOptions = EditorInfo.IME_ACTION_SEND
            minimumHeight = dp(56)
            setOnEditorActionListener { _, action, event ->
                val isEnter = event?.keyCode == KeyEvent.KEYCODE_ENTER && event.action == KeyEvent.ACTION_DOWN
                if (action == EditorInfo.IME_ACTION_SEND || isEnter) {
                    model.send(text.toString())
                    text.clear()
                }
                true
            }
        }
        add(input)
        board = BoardView(this)
        add(board)

        return ScrollView(this).apply {
            keepScreenOn = true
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
    }

    private fun text(size: Float, color: Int) = TextView(this).apply {
        textSize = size
        setTextColor(color)
    }

    private fun row(vararg buttons: Pair<String, () -> Unit>) = LinearLayout(this).apply {
        gravity = Gravity.CENTER
        for ((title, action) in buttons) {
            addView(
                Button(context).apply {
                    text = title
                    textSize = 16f
                    isAllCaps = false
                    minimumHeight = dp(56)
                    setOnClickListener { action() }
                },
                LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f),
            )
        }
    }

    private fun render() {
        val (title, color) = when (model.state) {
            AppModel.State.IDLE, AppModel.State.SPEAKING -> "Konuş" to 0xFF0B3D91
            AppModel.State.LISTENING -> "Dinliyorum" to 0xFFB00020
            AppModel.State.THINKING -> "Düşünüyorum" to 0xFF555555
        }
        if (talk.text != title) {
            talk.text = title
            talk.background = GradientDrawable().apply {
                cornerRadius = dp(24).toFloat()
                setColor(color.toInt())
            }
        }
        show(heard, if (model.heard.isEmpty()) "" else "Duyduğum: ${model.heard}")
        show(answer, model.answer)
        show(details, model.details.joinToString("\n"))
        show(clock, model.clock)
        gameButtons.visibility = if (model.isAnalysis) View.GONE else View.VISIBLE
        analysisButtons.visibility = if (model.isAnalysis) View.VISIBLE else View.GONE
        board.show(model.position, model.lastMove)
    }

    private fun show(view: TextView, text: String) {
        if (view.text.toString() != text) view.text = text
        view.visibility = if (text.isEmpty()) View.GONE else View.VISIBLE
    }

    companion object {
        private val talkKeys = setOf(
            KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE, KeyEvent.KEYCODE_MEDIA_PLAY, KeyEvent.KEYCODE_MEDIA_PAUSE,
            KeyEvent.KEYCODE_HEADSETHOOK,
        )

        /** Testler bilgisayardaki Stockfish'i verebilsin diye değiştirilebilir. */
        var createModel: (Activity) -> AppModel = { AppModel(it) }
    }
}
