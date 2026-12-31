package com.openvts.app

import android.Manifest
import android.app.Activity
import android.app.KeyguardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.lang.ref.WeakReference
import java.util.TimeZone

/** A window, not an Android service. The optional shortcut retains the existing
 * authenticated engine so a tap never needs to launch the main task. */
internal class FleetVoiceChannel(private val app: Context, val engine: FlutterEngine) {
    companion object {
        private const val PERMISSIONS = 52018
        var active: FleetVoiceChannel? = null
            private set
    }

    val retained get() = active === this
    private val main = Handler(Looper.getMainLooper())
    private val voice = MethodChannel(engine.dartExecutor.binaryMessenger, "openvts/fleet_voice")
    private val floating = MethodChannel(engine.dartExecutor.binaryMessenger, "openvts/fleet_floating")
    private val timeZone = MethodChannel(engine.dartExecutor.binaryMessenger, "openvts/timezone")
    private var host: WeakReference<Activity>? = null
    private var panel: FleetPanelActivity? = null
    private var launching = false
    private var permission: MethodChannel.Result? = null
    private var enabling = false
    private var starting: MethodChannel.Result? = null
    private var turn = false

    // Up to six seconds of the first phrase, in memory only. Capture starts
    // after a tap, live account check and panel focus. The decoder can load
    // concurrently without clipping words spoken immediately after tapping.
    private var prefix: ByteArray? = null
    private var prefixSize = 0
    private var ready = false
    private val prefixDeadline = Runnable {
        if (prefix != null && !turn) {
            discardPrefix()
            recorder.pause()
            ready = false
            panel?.render("preparing", hindi, false)
        }
    }
    private fun discardPrefix() {
        main.removeCallbacks(prefixDeadline)
        prefix?.fill(0)
        prefix = null
        prefixSize = 0
    }
    private fun collectPrefix() {
        if (prefix != null || turn || !usable(panel) ||
            app.checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) return
        prefix = ByteArray(16000 * 2 * 6)
        prefixSize = 0
        ready = false
        recorder.start()
        main.postDelayed(prefixDeadline, 6000)
    }
    private fun deliver(samples: ByteArray) {
        val buffer = prefix
        if (buffer == null) {
            if (turn) voice.invokeMethod("pcm", samples)
        } else {
            val count = minOf(samples.size, buffer.size - prefixSize)
            samples.copyInto(buffer, prefixSize, 0, count)
            prefixSize += count
        }
    }
    private var closed = false
    var hindi = false
        private set
    private val playback = FleetVoicePlayback(app)
    private val icon = FleetFloatingIcon(app, ::openPanel) {
        removeIcon()
        floating.invokeMethod("removed", null)
    }
    private val timeout = Runnable { fail("microphone_unavailable") }
    private val recorder = FleetVoiceRecorder(
        onStarted = {
            ready = true
            if (prefix != null) panel?.render("listening", hindi, false)
            main.removeCallbacks(timeout)
            starting?.success(true)
            starting = null
        },
        onPcm = ::deliver,
        onFailure = ::fail
    )
    init {
        voice.setMethodCallHandler(::handle)
        timeZone.setMethodCallHandler { call, result ->
            if (call.method == "getLocalTimezone") result.success(TimeZone.getDefault().id)
            else result.notImplemented()
        }
    }

    private fun unlocked(): Boolean {
        val keys = app.getSystemService(KeyguardManager::class.java) ?: return false
        return !keys.isDeviceLocked && !keys.isKeyguardLocked
    }
    private fun usable(activity: Activity?) = activity != null && !activity.isFinishing &&
        !activity.isDestroyed && activity.hasWindowFocus() && unlocked() &&
        (Build.VERSION.SDK_INT < 24 || !activity.isInPictureInPictureMode)

    fun attach(activity: Activity) { host = WeakReference(activity) }

    fun setMeterVisible(visible: Boolean) {
        if (turn && panel == null) voice.invokeMethod("meterVisible", visible)
    }

    fun mainStopped() {
        if (panel == null && turn) {
            releaseAudio()
            voice.invokeMethod("stopped", null)
        }
    }

    fun detach(): Boolean {
        host = null
        if (retained) return true
        close()
        return false
    }

    private fun openPanel() {
        if (launching || panel != null || turn || playback.active || !retained ||
            !unlocked() || !Settings.canDrawOverlays(app)) return
        launching = true
        try {
            app.startActivity(Intent(app, FleetPanelActivity::class.java).addFlags(
                Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS
            ))
            main.postDelayed({ launching = false }, 3000)
        } catch (_: RuntimeException) {
            launching = false
        }
    }

    fun showPanel(activity: FleetPanelActivity): Boolean {
        if (!launching || !retained || !unlocked() || panel != null || !icon.shown) return false
        launching = false
        panel = activity
        icon.setBusy(true)
        return true
    }

    fun tapped(activity: FleetPanelActivity) {
        if (activity === panel && usable(activity)) floating.invokeMethod("tap", null)
    }

    fun dismissed(activity: FleetPanelActivity) {
        if (panel !== activity) return
        panel = null
        releaseAudio()
        floating.invokeMethod("dismiss", null)
        icon.setBusy(false)
    }

    private fun enableIcon(result: MethodChannel.Result) {
        val ok = host?.get()?.isFinishing == false && icon.show()
        if (ok) active = this
        result.success(ok)
    }

    private fun removeIcon() {
        launching = false
        panel?.let { dismissed(it); it.finishAndRemoveTask() }
        icon.hide()
        if (!retained) return
        active = null
        if (host?.get() == null) main.post {
            if (!retained && host?.get() == null && !closed) {
                close()
                engine.destroy()
            }
        }
    }

    private fun handle(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "canReview" -> result.success(panel == null && usable(host?.get()))
            "panelAllowed" -> result.success(Settings.canDrawOverlays(app))
            "panelSettings" -> result.success(runCatching {
                val activity = host?.get() ?: return@runCatching false
                activity.startActivity(Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                    Uri.parse("package:" + app.packageName)))
                true
            }.getOrDefault(false))
            "setFloating" -> {
                if (call.argument<Boolean>("enabled") == true) {
                    hindi = call.argument<Boolean>("hindi") == true
                    if (!Settings.canDrawOverlays(app) || turn) result.success(false)
                    else withPermission(result, true)
                } else {
                    removeIcon()
                    result.success(true)
                }
            }
            "replyWindow" -> {
                if (turn) panel?.showRemaining(call.argument<Int>("remainingMs") ?: 0)
                result.success(true)
            }
            "panelPhase" -> {
                val phase = call.argument<String>("phase").orEmpty()
                hindi = call.argument<Boolean>("hindi") == true
                panel?.render(phase, hindi, call.argument<Boolean>("conversation") == true)
                if (phase == "preparing") collectPrefix()
                result.success(true)
            }
            "start" -> withPermission(result, false)
            "pause" -> {
                recorder.pause()
                playback.cancel()
                result.success(null)
            }
            "resume" -> {
                if (turn && usable(panel ?: host?.get())) recorder.start()
                else if (turn) fail("cancelled")
                result.success(null)
            }
            "stop" -> {
                releaseAudio()
                result.success(null)
            }
            "speak" -> {
                if (!usable(panel ?: host?.get())) {
                    result.success(false)
                    return
                }
                recorder.pause()
                playback.cancel()
                playback.play(call.argument<String>("text").orEmpty(),
                    call.argument<String>("locale").orEmpty()) { ok -> result.success(ok) }
            }
            "cancelSpeech" -> {
                playback.cancel()
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun withPermission(result: MethodChannel.Result, forIcon: Boolean) {
        val activity = if (forIcon) host?.get() else panel ?: host?.get()
        if (permission != null || starting != null || activity == null ||
            activity.isFinishing || activity.isDestroyed || !unlocked()) {
            if (forIcon) result.success(false) else result.error("cancelled", null, null)
            return
        }
        if (app.checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED) {
            if (forIcon) enableIcon(result) else start(result)
        } else if (activity === panel) {
            result.error("microphone_permission", null, null)
        } else {
            permission = result
            enabling = forIcon
            activity.requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), PERMISSIONS)
        }
    }

    fun onPermissionsResult(code: Int): Boolean {
        if (code != PERMISSIONS) return false
        val result = permission ?: return true
        permission = null
        if (app.checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            if (enabling) result.success(false) else result.error("microphone_permission", null, null)
        } else if (enabling) enableIcon(result)
        else {
            // Android may return the permission result just before focus.
            main.postDelayed({
                if (closed) result.error("cancelled", null, null) else start(result)
            }, 200)
        }
        return true
    }

    private fun start(result: MethodChannel.Result) {
        val activity = panel ?: host?.get()
        if (turn || activity == null || activity.isFinishing || activity.isDestroyed ||
            !unlocked() || (!activity.hasWindowFocus() && !activity.isChangingConfigurations)) {
            result.error("cancelled", null, null)
            return
        }
        turn = true
        voice.invokeMethod("meterVisible", panel == null)
        if (prefix != null && ready) {
            // Reply first so the controller enters listening before any
            // recognition event. Platform messages on this channel are FIFO.
            result.success(true)
            if (prefixSize > 0) voice.invokeMethod("pcm", prefix!!.copyOf(prefixSize))
            discardPrefix()
        } else {
            discardPrefix()
            starting = result
            main.postDelayed(timeout, 8000L)
            recorder.start()
        }
    }

    private fun fail(reason: String) {
        val report = starting == null && turn
        releaseAudio(reason)
        if (report) voice.invokeMethod(if (reason == "silenced") "silenced" else "error", null)
    }
    private fun releaseAudio(reason: String = "cancelled") {
        main.removeCallbacks(timeout)
        turn = false
        discardPrefix()
        ready = false
        recorder.pause()
        playback.close()
        starting?.error(reason, null, null)
        starting = null
    }

    private fun close() {
        if (closed) return
        closed = true
        releaseAudio()
        permission?.error("cancelled", null, null)
        permission = null
        recorder.close()
        voice.setMethodCallHandler(null)
        timeZone.setMethodCallHandler(null)
    }
}
