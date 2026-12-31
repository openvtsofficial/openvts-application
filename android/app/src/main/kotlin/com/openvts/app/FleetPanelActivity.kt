package com.openvts.app

import android.animation.ValueAnimator
import android.app.Activity
import android.content.res.Configuration
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.os.SystemClock
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.widget.LinearLayout
import android.widget.TextView
import kotlin.math.abs
import kotlin.math.sin

/** Only a live tap on the overlay can create this non-exported dialog.
 * No launcher, task in Recents, lock-screen bypass or background capture. */
class FleetPanelActivity : Activity() {
    private var owner: FleetVoiceChannel? = null
    private var tapped = false
    private var closing = false
    private var error = false
    private lateinit var status: TextView
    private lateinit var countdown: TextView
    private lateinit var close: TextView
    private lateinit var wave: Wave
    private fun dp(n: Int) = (n * resources.displayMetrics.density).toInt()
    private val dark by lazy {
        val prefs = getSharedPreferences("FlutterSharedPreferences", MODE_PRIVATE)
        when (prefs.getString("flutter.openvts_theme_mode", "light")) {
            "dark" -> true
            "system" -> (resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) ==
                Configuration.UI_MODE_NIGHT_YES
            else -> false
        }
    }
    private val ink get() = if (dark) Color.WHITE else Color.BLACK
    private val stop = Runnable { dismiss() }

    override fun onCreate(state: Bundle?) {
        super.onCreate(state)
        val channel = FleetVoiceChannel.active
        if (state != null || channel == null || !channel.showPanel(this)) {
            finishAndRemoveTask()
            return
        }
        owner = channel
        window.clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND)
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        setFinishOnTouchOutside(true)
        val row = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(14), dp(10), dp(8), dp(10))
            background = GradientDrawable().apply {
                setColor(if (dark) Color.rgb(25,25,25) else Color.WHITE)
                cornerRadius = dp(24).toFloat()
                setStroke(dp(1), if (dark) 0xff454545.toInt() else 0xffdddddd.toInt())
            }
        }
        wave = Wave()
        row.addView(wave, LinearLayout.LayoutParams(dp(42), dp(42)))
        val center = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(12),0,0,0)
        }
        center.addView(TextView(this).apply {
            text = "Fleet Agent"
            setTypeface(Typeface.DEFAULT, Typeface.BOLD)
            textSize = 16f
            setTextColor(ink)
        })
        status = TextView(this).apply {
            textSize = 14f
            setTextColor(if(dark) 0xffdddddd.toInt() else 0xff525252.toInt())
            accessibilityLiveRegion = View.ACCESSIBILITY_LIVE_REGION_POLITE
        }
        center.addView(status)
        row.addView(center, LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))
        // Separate from the live region so screen readers don't announce
        // each second over the user's question. The speech worker owns expiry.
        countdown = TextView(this).apply {
            visibility = View.GONE
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
            setTextColor(ink)
            textSize = 13f
            typeface = Typeface.MONOSPACE
            gravity = Gravity.CENTER
        }
        row.addView(countdown, LinearLayout.LayoutParams(dp(42), dp(40)))
        close = TextView(this).apply {
            text = "×"
            gravity = Gravity.CENTER
            setTextColor(ink)
            textSize = 26f
            isFocusable = true
            setOnClickListener { dismiss() }
        }
        row.addView(close, LinearLayout.LayoutParams(dp(48),dp(48)))
        setContentView(row)
        window.setGravity(Gravity.BOTTOM or Gravity.CENTER_HORIZONTAL)
        window.attributes = window.attributes.apply { y = dp(32) }
        val width = (resources.displayMetrics.widthPixels - dp(32)).coerceAtMost(dp(326))
        window.setLayout(width, WindowManager.LayoutParams.WRAP_CONTENT)
        render("preparing", channel.hindi, false)
    }

    override fun onWindowFocusChanged(focus: Boolean) {
        super.onWindowFocusChanged(focus)
        if (focus && !tapped && !closing && owner != null) {
            tapped = true
            owner?.tapped(this)
        } else if (!focus && tapped && !closing) dismiss()
    }

    private var listening = false
    private var deadline = 0L
    private val tick = object : Runnable {
        override fun run() {
            if (closing || !listening) return
            val remaining = deadline - SystemClock.elapsedRealtime()
            if (remaining <= 0) {
                countdown.visibility = View.GONE
                return
            }
            countdown.visibility = View.VISIBLE
            countdown.text = "${(remaining + 999) / 1000}s"
            countdown.postDelayed(this, (remaining - 1) % 1000 + 1)
        }
    }

    fun showRemaining(milliseconds: Int) {
        if (!listening || closing) return
        countdown.removeCallbacks(tick)
        deadline = SystemClock.elapsedRealtime() + milliseconds
        tick.run()
    }

    fun render(phase: String, hindi: Boolean, conversation: Boolean) {
        if (closing || !::status.isInitialized) return
        listening = phase == "listening"
        countdown.removeCallbacks(tick)
        countdown.visibility = View.GONE
        if (phase == "idle") {
            if (!error) dismiss()
            return
        }
        if (error) return
        close.contentDescription = if (hindi) "बातचीत बंद करें" else "End conversation"
        status.text = when (phase) {
            "listening" -> if (conversation) {
                if (hindi) "अगला सवाल पूछें" else "Ask another question"
            } else if (hindi) "सुन रहा हूँ…" else "Listening…"
            "transcribing" -> if (hindi) "आवाज़ पहचान रहा हूँ…" else "Transcribing…"
            "speaking" -> if (hindi) "जवाब सुना रहा हूँ…" else "Speaking…"
            "asking" -> if (hindi) "जाँच रहा हूँ…" else "Checking your fleet…"
            "error" -> if (hindi) "फिर कोशिश करें" else "Please try again"
            else -> if (hindi) "तैयार हो रहा हूँ…" else "Getting ready…"
        }
        error = phase == "error"
        wave.live = phase == "listening" || phase == "speaking"
        status.removeCallbacks(stop)
        status.postDelayed(stop, if (error) 2400L else 90000L)
    }

    private fun dismiss() {
        if (closing) return
        closing = true
        if (::countdown.isInitialized) countdown.removeCallbacks(tick)
        if (::status.isInitialized) status.removeCallbacks(stop)
        owner?.dismissed(this)
        owner = null
        finishAndRemoveTask()
    }

    override fun onPause() {
        dismiss()
        super.onPause()
    }

    override fun onDestroy() {
        if (::countdown.isInitialized) countdown.removeCallbacks(tick)
        if (::status.isInitialized) status.removeCallbacks(stop)
        owner?.dismissed(this)
        owner = null
        super.onDestroy()
    }

    private inner class Wave : View(this@FleetPanelActivity) {
        var live = false
        private val pen = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            strokeWidth = dp(2).toFloat()
            strokeCap = Paint.Cap.ROUND
        }
        private var t = 0f
        private val pulse = ValueAnimator.ofFloat(0f, 6.283185f).apply {
            duration = 1100
            repeatCount = ValueAnimator.INFINITE
            interpolator = android.view.animation.LinearInterpolator()
            addUpdateListener { t = it.animatedValue as Float; invalidate() }
        }
        override fun onAttachedToWindow() { super.onAttachedToWindow(); pulse.start() }
        override fun onDetachedFromWindow() { pulse.cancel(); super.onDetachedFromWindow() }
        override fun onDraw(canvas: Canvas) {
            pen.color = ink
            canvas.drawCircle(width / 2f, height / 2f, width / 2f, pen)
            pen.color = if (dark) Color.BLACK else Color.WHITE
            for (i in 0..4) {
                val x = width / 2f + dp(5) * (i - 2)
                val y = height / 2f
                val half = dp(1) + (if (live) dp(10 - 3 * abs(i - 2)) else dp(3)) *
                    (0.6f + 0.4f * sin(t + i * 1.2f))
                canvas.drawLine(x, y - half, x, y + half, pen)
            }
        }
    }
}
