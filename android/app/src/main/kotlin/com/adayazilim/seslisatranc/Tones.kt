package com.adayazilim.seslisatranc

import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioTrack
import kotlin.math.PI
import kotlin.math.min
import kotlin.math.sin

/** Kısa işaret sesleri: mikrofon açıldı (yükselen), kapandı (alçalan), anlaşılmadı (iki kalın). */
class Tones(private val settings: Settings) {
    private val opened = track(660.0, 990.0)
    private val closed = track(990.0, 660.0)
    private val unclear = track(220.0, 0.0, 220.0)

    private val silence = track(0.0, 0.0, 0.0)

    /**
     * Android iki parmakla çift dokunmayı en son ses çalan uygulamaya verir. Konuşan ses telefonun kendi
     * programından geldiği için sayılmaz; uygulama öne gelince duyulmayan kısa bir ses çalar.
     */
    fun claimMediaButton() = play(silence)

    fun playOpened() = signal(opened)
    fun playClosed() = signal(closed)
    fun playUnclear() = signal(unclear)

    fun release() = listOf(opened, closed, unclear, silence).forEach { it.release() }

    private fun signal(track: AudioTrack) {
        if (settings.hasSignals) play(track)
    }

    private fun play(track: AudioTrack) {
        if (track.state != AudioTrack.STATE_INITIALIZED) return
        track.stop()
        track.reloadStaticData()
        track.play()
    }

    private fun track(vararg frequencies: Double): AudioTrack {
        val length = RATE * 70 / 1000
        val samples = ShortArray(length * frequencies.size) { i ->
            val at = i % length
            // Başı ve sonu yumuşatılır, yoksa çıtlar.
            val edge = min(1.0, min(at, length - at) / 200.0)
            (sin(2 * PI * frequencies[i / length] * at / RATE) * edge * 9000).toInt().toShort()
        }
        val track = AudioTrack.Builder()
            .setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                    .build(),
            )
            .setAudioFormat(
                AudioFormat.Builder()
                    .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                    .setSampleRate(RATE)
                    .setChannelMask(AudioFormat.CHANNEL_OUT_MONO)
                    .build(),
            )
            .setTransferMode(AudioTrack.MODE_STATIC)
            .setBufferSizeInBytes(samples.size * 2)
            .build()
        track.write(samples, 0, samples.size)
        return track
    }

    private companion object {
        const val RATE = 44100
    }
}
