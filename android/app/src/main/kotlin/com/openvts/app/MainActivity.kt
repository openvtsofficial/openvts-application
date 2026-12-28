package com.openvts.app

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

    private fun supportsMapPip() = Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
        packageManager.hasSystemFeature(PackageManager.FEATURE_PICTURE_IN_PICTURE)

    private fun enterMapPip(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O || !supportsMapPip() ||
            isFinishing || isDestroyed || !hasWindowFocus()) return false
        // Only the explicit live-map action requests PiP. Other screens
        // should never float when the user presses Home.
        return try {
            val params = PictureInPictureParams.Builder()
                .setAspectRatio(Rational(4, 3))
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
        mapPip = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "openvts/map_pip")
        mapPip?.setMethodCallHandler { call, result ->
            when (call.method) {
                "supported" -> result.success(supportsMapPip())
                "enter" -> result.success(enterMapPip())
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
        mapPip?.setMethodCallHandler(null)
        mapPip = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
