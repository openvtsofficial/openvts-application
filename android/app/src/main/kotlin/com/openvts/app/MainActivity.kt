package com.openvts.app

import android.Manifest
import android.app.PictureInPictureParams
import android.content.Context
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.os.Build
import android.util.Rational
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var mapPip: MethodChannel? = null
    private var dashcam: MethodChannel? = null
    private var fleetVoice: FleetVoiceChannel? = null
    private var reattachingVoice = false
    private var retainedOnDetach = false
    private var pendingMicrophone: MethodChannel.Result? = null

    private fun requestMicrophone(result: MethodChannel.Result) {
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED) {
            result.success(true)
        } else if (pendingMicrophone != null || isFinishing || isDestroyed) {
            result.success(false)
        } else {
            pendingMicrophone = result
            requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), MICROPHONE_REQUEST)
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int, permissions: Array<out String>, grantResults: IntArray
    ) {
        if (fleetVoice?.onPermissionsResult(requestCode) == true) return
        if (requestCode == MICROPHONE_REQUEST) {
            pendingMicrophone?.success(grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED)
            pendingMicrophone = null
            return
        }
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
    }

    private companion object {
        const val MICROPHONE_REQUEST = 52017
    }

    private fun supportsMapPip() = Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
        packageManager.hasSystemFeature(PackageManager.FEATURE_PICTURE_IN_PICTURE)

    private fun enterPip(video: Boolean): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O || !supportsMapPip() ||
            isFinishing || isDestroyed || !hasWindowFocus() || isInPictureInPictureMode) return false
        // Only an explicit map or camera action can float this activity.
        return try {
            val params = PictureInPictureParams.Builder()
                .setAspectRatio(if (video) Rational(16, 9) else Rational(4, 3))
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                params.setSeamlessResizeEnabled(false)
            }
            enterPictureInPictureMode(params.build())
        } catch (_: IllegalStateException) {
            false
        } catch (_: SecurityException) {
            false
        }
    }

    override fun onPictureInPictureModeChanged(inPip: Boolean, config: Configuration) {
        super.onPictureInPictureModeChanged(inPip, config)
        mapPip?.invokeMethod("changed", inPip)
    }

    override fun provideFlutterEngine(context: Context): FlutterEngine {
        FleetVoiceChannel.active?.let {
            reattachingVoice = true
            return it.engine
        }
        // The localization plugin keeps the engine's original Context. Use the
        // application here so the optional icon can outlive this UI.
        // FlutterActivity still starts Dart and attaches ActivityAware plugins.
        return FlutterEngine(
            context.applicationContext, flutterShellArgs.toArray(), true, shouldRestoreAndSaveState()
        )
    }

    override fun shouldRestoreAndSaveState() =
        !reattachingVoice && super.shouldRestoreAndSaveState()

    // Flutter also checks this before detaching an existing Activity when the
    // notification opens a new one, and again after cleanUpFlutterEngine().
    override fun shouldDestroyEngineWithHost() =
        !retainedOnDetach && fleetVoice?.retained != true

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val voice = FleetVoiceChannel.active?.takeIf { it.engine === flutterEngine }
            ?: FleetVoiceChannel(applicationContext, flutterEngine)
        voice.attach(this)
        fleetVoice = voice
        dashcam = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "openvts/dashcam")
        dashcam?.setMethodCallHandler { call, result ->
            if (call.method == "microphone") requestMicrophone(result)
            else result.notImplemented()
        }
        mapPip = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "openvts/map_pip")
        mapPip?.setMethodCallHandler { call, result ->
            when (call.method) {
                "supported" -> result.success(supportsMapPip())
                "enter" -> result.success(enterPip(video = false))
                "enterVideo" -> result.success(enterPip(video = true))
                else -> result.notImplemented()
            }
        }
    }

    override fun onStop() {
        fleetVoice?.mainStopped()
        super.onStop()
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        fleetVoice?.setMeterVisible(hasFocus)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        retainedOnDetach = fleetVoice?.detach() == true
        fleetVoice = null
        pendingMicrophone?.success(false)
        pendingMicrophone = null
        dashcam?.setMethodCallHandler(null)
        dashcam = null
        mapPip?.setMethodCallHandler(null)
        mapPip = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
