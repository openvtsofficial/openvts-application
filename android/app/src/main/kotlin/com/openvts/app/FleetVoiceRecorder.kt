package com.openvts.app

import android.annotation.SuppressLint
import android.media.AudioFormat
import android.media.AudioRecord
import android.media.MediaRecorder
import android.os.Handler
import android.os.Looper
import android.os.Process
import android.os.SystemClock
import java.util.concurrent.Semaphore
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit
import java.util.concurrent.LinkedBlockingQueue

/** Created on demand. No reading, retry, polling or active worker while the icon is idle. */
internal class FleetVoiceRecorder(
    private val onStarted: () -> Unit,
    private val onPcm: (ByteArray) -> Unit,
    private val onFailure: (String) -> Unit
) {
    private companion object {
        const val RATE = 16000
        const val MONO = AudioFormat.CHANNEL_IN_MONO
        const val FORMAT = AudioFormat.ENCODING_PCM_16BIT
        const val CHUNK = RATE * 2 * 80 / 1000
    }
    private val main = Handler(Looper.getMainLooper())
    private val worker = ThreadPoolExecutor(0, 1, 2, TimeUnit.SECONDS, LinkedBlockingQueue<Runnable>())
    private val pending = Semaphore(8)
    @Volatile private var current: Any? = null

    fun start() {
        if (current != null) return
        val token = Any()
        current = token
        worker.execute {
            if (current !== token) return@execute
            try {
                capture(token)
            } catch (_: SecurityException) {
                main.post { if (current === token) onFailure("microphone_permission") }
            } catch (_: RuntimeException) {
                main.post { if (current === token) onFailure("microphone_unavailable") }
            }
        }
    }

    @SuppressLint("MissingPermission") // The channel checks permission and foreground visibility.
    private fun capture(token: Any) {
        Process.setThreadPriority(Process.THREAD_PRIORITY_AUDIO)
        val minimum = AudioRecord.getMinBufferSize(RATE, MONO, FORMAT)
        check(minimum > 0)
        val mic = AudioRecord(
            MediaRecorder.AudioSource.VOICE_RECOGNITION, RATE, MONO, FORMAT, maxOf(minimum, CHUNK * 8)
        )
        try {
            check(mic.state == AudioRecord.STATE_INITIALIZED)
            if (current !== token) return
            mic.startRecording()
            check(mic.recordingState == AudioRecord.RECORDSTATE_RECORDING)
            main.post { if (current === token) onStarted() }
            val buffer = ByteArray(CHUNK)
            var silentBytes = 0
            var lastFrame = SystemClock.elapsedRealtime()
            while (current === token) {
                val count = mic.read(buffer, 0, CHUNK, AudioRecord.READ_NON_BLOCKING)
                val now = SystemClock.elapsedRealtime()
                check(count >= 0 && now - lastFrame < 3500)
                if (count == 0) {
                    SystemClock.sleep(32)
                    continue
                }
                lastFrame = now
                silentBytes = if ((0 until count).none { buffer[it] != 0.toByte() }) silentBytes + count else 0
                if (silentBytes >= RATE * 2 * 2) {
                    main.post { if (current === token) onFailure("silenced") }
                    return
                }
                if (pending.tryAcquire()) {
                    val samples = buffer.copyOf(count)
                    main.post {
                        pending.release()
                        if (current === token) onPcm(samples)
                    }
                }
                if (count < CHUNK) SystemClock.sleep(32)
            }
        } finally {
            mic.release()
        }
    }
    fun pause() { current = null }
    fun close() {
        pause()
        worker.shutdown()
    }
}
