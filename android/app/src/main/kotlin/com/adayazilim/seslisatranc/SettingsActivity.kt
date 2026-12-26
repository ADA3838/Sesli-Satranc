package com.adayazilim.seslisatranc

import android.Manifest
import android.app.Activity
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS
import android.widget.CheckBox

/** Telefonun bu uygulamaya ait sayfası; mikrofon izni orada açılır. */
fun Activity.openPermissions() {
    open(Intent(ACTION_APPLICATION_DETAILS_SETTINGS, Uri.fromParts("package", packageName, null)))
}

/** Seçilen ayar hemen geçerlidir, ayrıca kaydetmek gerekmez. */
class SettingsActivity : Page() {
    private val speaker by lazy { Speaker(this, app.settings) }
    private var hasVoice: Boolean? = null
    private lateinit var microphone: android.widget.TextView

    override fun build() {
        val settings = app.settings
        title("Ayarlar")
        paragraph("Değişiklikler kendiliğinden saklanır.")

        heading("Ses")
        val speed = Row(column, "Konuşma hızı", SpeechSpeed.entries, settings.speed) { it.title }
        makeAdjustable(speed.spinner, "Konuşma hızı")
        speed.onChange { settings.speed = it }
        button("Sesi dinle") { speaker.say("At Fatsa üç. Rakip: Piyon Edirne beş.") {} }
        check("Mikrofon sesleri: açıldı, kapandı, anlaşılmadı", settings.hasSignals) { settings.hasSignals = it }
        check("Titreşim", settings.hasVibration) { settings.hasVibration = it }
        if (hasVoice == false) paragraph("Telefonunda Türkçe konuşma sesi bulunamadı. Aşağıdan yükleyebilirsin.")
        button("Telefonun konuşma sesini değiştir") { open(Intent("com.android.settings.TTS_SETTINGS")) }

        lateinit var rows: PreferenceRows
        var isBuilt = false
        rows = PreferenceRows(column, Choices.load(settings.file).preferences) {
            if (isBuilt) Choices.load(settings.file).copy(preferences = rows.value).save(settings.file)
        }
        isBuilt = true

        heading("Mikrofon")
        microphone = paragraph("")
        button("Telefonun izin sayfasını aç", ::openPermissions)
        backButton()
        showMicrophone()
    }

    private fun check(title: String, isOn: Boolean, action: (Boolean) -> Unit) = add(
        CheckBox(this).apply {
            text = title
            textSize = 18f
            minimumHeight = dp(56)
            isChecked = isOn
            setOnCheckedChangeListener { _, new -> action(new) }
        },
    )

    private fun showMicrophone() {
        val isOn = checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED
        microphone.text = if (isOn) "Mikrofon izni açık." else "Mikrofon izni kapalı. Hamleni yazarak oynayabilirsin."
    }

    override fun onStart() {
        super.onStart()
        showMicrophone()
        if (hasVoice == null) speaker.whenReady {
            hasVoice = it
            if (!it) fill()
        }
    }

    override fun onStop() {
        speaker.stop()
        super.onStop()
    }

    override fun onDestroy() {
        speaker.shutdown()
        super.onDestroy()
    }
}
