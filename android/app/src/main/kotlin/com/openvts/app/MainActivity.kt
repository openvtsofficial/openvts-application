package com.openvts.app

import android.Manifest
import android.app.PictureInPictureParams
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.os.Build
import android.util.Rational
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.TimeZone

class MainActivity : FlutterActivity() {
    private var mapPip: MethodChannel? = null
    private var dashcam: MethodChannel? = null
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

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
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
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "openvts/timezone"
        ).setMethodCallHandler { call, result ->
            if (call.method == "getLocalTimezone") {
                result.success(TimeZone.getDefault().id)
            } else {
                result.notImplemented()
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        pendingMicrophone?.success(false)
        pendingMicrophone = null
        dashcam?.setMethodCallHandler(null)
        dashcam = null
        mapPip?.setMethodCallHandler(null)
        mapPip = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
