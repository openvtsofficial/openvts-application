package com.openvts.app

import android.app.AppOpsManager
import android.app.KeyguardManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.res.Configuration
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.PixelFormat
import android.graphics.Point
import android.hardware.display.DisplayManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.provider.Settings
import android.view.Display
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.ViewConfiguration
import android.view.WindowInsets
import android.view.WindowManager
import android.view.WindowManager.LayoutParams
import android.view.accessibility.AccessibilityNodeInfo
import androidx.core.content.ContextCompat
import kotlin.math.roundToInt

/** A user-enabled app-process overlay. No service, microphone, wake lock or polling. */
internal class FleetFloatingIcon(
    private val app: Context,
    private val onTap: () -> Unit,
    private val onRemoved: () -> Unit
) {
    private val main = Handler(Looper.getMainLooper())
    private val ops = app.getSystemService(AppOpsManager::class.java)
    private var icon: Bubble? = null
    private var busy = false
    val shown: Boolean get() = icon != null

    private fun allowed() = runCatching { Settings.canDrawOverlays(app) }.getOrDefault(false)

    private fun unlocked(): Boolean {
        val keys = app.getSystemService(KeyguardManager::class.java) ?: return false
        return !keys.isKeyguardLocked && !keys.isDeviceLocked &&
            app.getSystemService(PowerManager::class.java)?.isInteractive == true
    }

    private val permission = AppOpsManager.OnOpChangedListener { _, _ ->
        main.post { refresh() }
    }
    private val screen = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            if (intent.action == Intent.ACTION_SCREEN_OFF) {
                icon?.visibility = View.INVISIBLE
            } else {
                refresh()
            }
        }
    }

    fun show(): Boolean {
        if (shown) {
            refresh()
            return shown
        }
        if (Build.VERSION.SDK_INT < 26 || !allowed() || !unlocked()) return false
        return try {
            // Use a visual context for the window, without retaining any Activity.
            val context = if (Build.VERSION.SDK_INT >= 30) {
                val display = app.getSystemService(DisplayManager::class.java)
                    ?.getDisplay(Display.DEFAULT_DISPLAY) ?: return false
                app.createDisplayContext(display)
                    .createWindowContext(LayoutParams.TYPE_APPLICATION_OVERLAY, null)
            } else app
            val manager = context.getSystemService(WindowManager::class.java) ?: return false
            val view = Bubble(context, manager)
            icon = view
            ContextCompat.registerReceiver(app, screen, IntentFilter().apply {
                addAction(Intent.ACTION_SCREEN_OFF)
                addAction(Intent.ACTION_SCREEN_ON)
                addAction(Intent.ACTION_USER_PRESENT)
            }, ContextCompat.RECEIVER_NOT_EXPORTED)
            ops?.startWatchingMode(AppOpsManager.OPSTR_SYSTEM_ALERT_WINDOW, app.packageName, permission)
            view.position()
            manager.addView(view, view.params)
            refresh()
            shown
        } catch (_: RuntimeException) {
            hide()
            false
        }
    }

    fun hide() {
        val view = icon ?: return
        icon = null
        busy = false
        runCatching { ops?.stopWatchingMode(permission) }
        runCatching { app.unregisterReceiver(screen) }
        runCatching { view.manager.removeViewImmediate(view) }
    }

    private fun removed() {
        if (!shown) return
        hide()
        onRemoved()
    }

    fun setBusy(busy: Boolean) {
        if (!shown) return
        this.busy = busy
        refresh()
    }

    private fun refresh() {
        val view = icon ?: return
        if (!allowed()) return removed()
        view.visibility = if (busy || !unlocked()) View.INVISIBLE else View.VISIBLE
    }

    private inner class Bubble(context: Context, val manager: WindowManager) : View(context) {
        private val pen = Paint(Paint.ANTI_ALIAS_FLAG).apply { strokeCap = Paint.Cap.ROUND }
        private val bars = floatArrayOf(2f, 5f, 8f, 4f, 1.5f)
        private val slop = ViewConfiguration.get(context).scaledTouchSlop
        private val hi get() = resources.configuration.locales[0].language == "hi"
        private val dismiss get() = if (hi) "आइकन हटाएँ" else "Remove floating icon"
        private var right = true
        private var level = .24f
        private var edge = 0
        private var maxX = 0
        private var maxY = 0
        private var startX = 0f
        private var startY = 0f
        private var originX = 0
        private var originY = 0
        private var dragging = false
        private val hold = Runnable { if (isPressed && isShown) performLongClick() }
        val params = LayoutParams(
            1, 1, LayoutParams.TYPE_APPLICATION_OVERLAY,
            LayoutParams.FLAG_NOT_FOCUSABLE or LayoutParams.FLAG_NOT_TOUCH_MODAL,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.LEFT
            title = "Fleet Agent"
            if (Build.VERSION.SDK_INT >= 30) {
                setFitInsetsTypes(WindowInsets.Type.systemBars() or WindowInsets.Type.displayCutout())
                setFitInsetsIgnoringVisibility(true)
            }
        }

        init {
            importantForAccessibility = IMPORTANT_FOR_ACCESSIBILITY_YES
            filterTouchesWhenObscured = true
            setOnClickListener {
                refresh()
                if (icon === this && isShown && !busy && unlocked()) onTap()
            }
            setOnLongClickListener {
                if (icon === this) removed()
                true
            }
        }

        override fun onInitializeAccessibilityNodeInfo(info: AccessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(info)
            info.className = "android.widget.Button"
            info.isDismissable = true
            info.addAction(AccessibilityNodeInfo.AccessibilityAction(
                AccessibilityNodeInfo.ACTION_LONG_CLICK, dismiss
            ))
            info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_DISMISS)
        }

        override fun performAccessibilityAction(action: Int, arguments: Bundle?): Boolean =
            if (action == AccessibilityNodeInfo.ACTION_DISMISS) performLongClick()
            else super.performAccessibilityAction(action, arguments)

        @Suppress("DEPRECATION")
        fun position() {
            contentDescription = if (hi) "Fleet Agent खोलें" else "Open Fleet Agent"
            val density = resources.displayMetrics.density
            val size = (48 * density).roundToInt()
            params.width = size
            params.height = size
            // The top-left origin is relative to the inset-fitted window frame.
            val frame = if (Build.VERSION.SDK_INT >= 30) {
                val metrics = manager.currentWindowMetrics
                val insets = metrics.windowInsets.getInsetsIgnoringVisibility(
                    WindowInsets.Type.systemBars() or WindowInsets.Type.displayCutout()
                )
                Point(metrics.bounds.width() - insets.left - insets.right,
                    metrics.bounds.height() - insets.top - insets.bottom)
            } else Point().also { manager.defaultDisplay.getSize(it) }
            edge = (8 * density).roundToInt()
            maxX = (frame.x - size - edge).coerceAtLeast(edge)
            maxY = (frame.y - size - edge).coerceAtLeast(edge)
            params.x = if (right) maxX else edge
            params.y = edge + ((maxY - edge) * level).roundToInt()
        }

        private fun move() {
            if (icon !== this) return
            try {
                manager.updateViewLayout(this, params)
            } catch (_: RuntimeException) {
                removed()
            }
        }

        override fun onConfigurationChanged(newConfig: Configuration) {
            super.onConfigurationChanged(newConfig)
            post {
                if (icon === this) {
                    position()
                    move()
                }
            }
        }

        override fun onDetachedFromWindow() {
            removeCallbacks(hold)
            super.onDetachedFromWindow()
            main.post { if (icon === this) removed() }
        }

        override fun onTouchEvent(event: MotionEvent): Boolean {
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    startX = event.rawX
                    startY = event.rawY
                    originX = params.x
                    originY = params.y
                    isPressed = true
                    dragging = false
                    postDelayed(hold, ViewConfiguration.getLongPressTimeout().toLong())
                    invalidate()
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = event.rawX - startX
                    val dy = event.rawY - startY
                    if (!dragging && isPressed && dx * dx + dy * dy > slop * slop) {
                        dragging = true
                        removeCallbacks(hold)
                        isPressed = false
                        invalidate()
                    }
                    if (dragging) {
                        params.x = (originX + dx.roundToInt()).coerceIn(edge, maxX)
                        params.y = (originY + dy.roundToInt()).coerceIn(edge, maxY)
                        move()
                    }
                }
                MotionEvent.ACTION_CANCEL, MotionEvent.ACTION_POINTER_DOWN, MotionEvent.ACTION_UP -> {
                    removeCallbacks(hold)
                    val tap = event.actionMasked == MotionEvent.ACTION_UP && isPressed
                    isPressed = false
                    invalidate()
                    if (dragging) {
                        dragging = false
                        right = params.x >= (edge + maxX) / 2
                        level = (params.y - edge).toFloat() / (maxY - edge).coerceAtLeast(1)
                        params.x = if (right) maxX else edge
                        move()
                    } else if (tap) performClick()
                }
            }
            return true
        }

        override fun onDraw(canvas: Canvas) {
            super.onDraw(canvas)
            val dp = width / 48f
            canvas.translate(width / 2f, height / 2f)
            val scale = if (isPressed) dp * .92f else dp
            canvas.scale(scale, scale)
            pen.style = Paint.Style.FILL
            pen.color = 0x26000000
            canvas.drawCircle(0f, 1f, 21f, pen)
            pen.color = Color.WHITE
            canvas.drawCircle(0f, 0f, 20f, pen)
            pen.color = 0xff101010.toInt()
            canvas.drawCircle(0f, 0f, 19f, pen)
            pen.color = Color.WHITE
            pen.strokeWidth = 2.4f
            for (i in bars.indices) {
                val x = (i - 2) * 4.3f
                canvas.drawLine(x, -bars[i], x, bars[i], pen)
            }
        }
    }
}
