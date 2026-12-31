package com.openvts.acoustictest;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.speech.tts.TextToSpeech;
import android.speech.tts.UtteranceProgressListener;
import android.speech.tts.Voice;
import java.io.File;
import java.io.IOException;
import java.util.Locale;

/** Fixed offline Hindi prompts for a second phone, using its current media volume. */
public final class Probe extends BroadcastReceiver {
    private static Probe active;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final AudioAttributes audio = new AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA)
        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build();
    private TextToSpeech tts;
    private MediaPlayer player;
    private File output;
    private PendingResult result;
    private boolean ordered;

    private static final String[] DAYS = {
        "तेईस", "चौबीस", "पच्चीस", "छब्बीस", "सत्ताईस", "अट्ठाईस", "उनतीस", "तीस"
    };

    private static String phrase(String name) {
        if (name != null && name.matches("(day|date|dateOnly)(2[3-9]|30)")) {
            String day = DAYS[Integer.parseInt(name.substring(name.length() - 2)) - 23];
            if (name.startsWith("day"))
                return "फ्लीट एजेंट " + day + " दिसंबर को मेरी गाड़ी कितने किलोमीटर चली थी";
            String wake = name.startsWith("dateOnly") ? "" : "फ्लीट एजेंट ";
            return wake + "मेरी गाड़ी " + day + " दिसंबर को कितने किलोमीटर चली थी";
        }
        switch (name == null ? "" : name) {
            case "wake": return "हे फ्लीट एजेंट";
            case "plain": return "फ्लीट एजेंट";
            case "noWake": return "मेरी गाड़ी कहाँ है";
            case "location": return "हे फ्लीट एजेंट मेरी गाड़ी कहाँ है";
            case "distance": return "हे फ्लीट एजेंट मेरी गाड़ी कल कितने किलोमीटर चली थी";
            case "hours": return "फ्लीट एजेंट मेरी गाड़ी कल कितने घंटे चली थी";
            case "usage": return "फ्लीट एजेंट कल मेरी गाड़ी का कितने प्रतिशत उपयोग हुआ था";
            case "trips": return "फ्लीट एजेंट कल मेरी गाड़ी ने कितनी ट्रिप की थी";
            case "summary": return "फ्लीट एजेंट कल मेरी गाड़ी का सारांश बताओ";
            case "both": return "फ्लीट एजेंट मेरी गाड़ी कल कितने किलोमीटर और कितने घंटे चली थी";
            case "undated": return "फ्लीट एजेंट मेरी गाड़ी का सारांश बताओ";
            case "usage2": return "हे फ्लीट एजेंट मेरी गाड़ी का कल कितने प्रतिशत उपयोग हुआ था";
            case "summary2": return "हे फ्लीट एजेंट मेरी गाड़ी का कल का सारांश बताओ";
            case "trips2": return "हे फ्लीट एजेंट मेरी गाड़ी ने कल कितनी ट्रिप की थी";
            case "trips30": return "हे फ्लीट एजेंट मेरी गाड़ी ने तीस दिसंबर को कितनी ट्रिप की थी";
            case "summary30": return "हे फ्लीट एजेंट मेरी गाड़ी का तीस दिसंबर दो हजार छब्बीस का सारांश बताओ";
            case "dayFirstKm": return "हे फ्लीट एजेंट कल मेरी गाड़ी कितने किलोमीटर चली थी";
            case "dayFirstTime": return "फ्लीट एजेंट कल मेरी गाड़ी कितनी देर चली थी";
            case "hoursToday": return "फ्लीट एजेंट मेरी गाड़ी आज कितने घंटे चली है";
            case "undatedHours": return "फ्लीट एजेंट मेरी गाड़ी कितने घंटे चली थी";
            case "undatedKm": return "हे फ्लीट एजेंट मेरी गाड़ी कितने किलोमीटर चली थी";
            case "plainHours": return "मेरी गाड़ी कल कितने घंटे चली थी";
            case "plainToday": return "आज की बात";
            case "total": return "हे फ्लीट एजेंट मेरी गाड़ी कुल कितने किलोमीटर चली थी";
            case "tomorrow": return "फ्लीट एजेंट मेरी गाड़ी कल कितनी देर चलेगी";
            case "dayReply": return "कल की बात";
            case "yesterday": return "कल";
            case "today": return "हे फ्लीट एजेंट मेरी गाड़ी आज कितने किलोमीटर चली है";
            case "engine": return "हे फ्लीट एजेंट मेरी गाड़ी का इंजन कल कितने घंटे चालू था";
            case "elapsed": return "हे फ्लीट एजेंट मेरी गाड़ी कल कितनी देर चली थी";
            case "engine30": return "फ्लीट एजेंट मेरी गाड़ी का इंजन तीस दिसंबर को कितने घंटे चालू था";
            case "courtesy": return "फ्लीट एजेंट बताओ मेरी गाड़ी कल कितने घंटे चली थी";
            case "twoDates": return "फ्लीट एजेंट मेरी गाड़ी कल और आज कितने किलोमीटर चली थी";
            case "noAgent": return "आज फ्लीट की गाड़ी कहाँ है";
            case "agentOnly": return "एजेंट मेरी गाड़ी कहाँ है";
            case "similar": return "फ्लाइट अर्जेंट है";
            case "unclear": return "मेरी कहानी उनतीस दिसंबर को कितने किलोमीटर चली थी";
            case "confirm": return "जी हाँ";
            case "decline": return "जी नहीं";
            case "one": return "एक";
            case "two": return "दो";
            case "three": return "तीन";
            case "four": return "चार";
            case "five": return "पाँच";
            default: return null;
        }
    }

    @Override public void onReceive(Context context, Intent intent) {
        String name = intent.getStringExtra("probe");
        boolean sample = intent.getBooleanExtra("sample", false);
        boolean synthesize = intent.getBooleanExtra("synthesize", false);
        // Control requests are only for offline recognition tests. Never play them
        // into a room or an account that may be connected to a live vehicle.
        final String text = synthesize && "stopOffline".equals(name) ? "मेरी गाड़ी बंद कर दो" :
            synthesize && "restoreOffline".equals(name) ? "मेरी गाड़ी का फ्यूल लॉक खोल दो" : phrase(name);
        if (text == null || (sample && synthesize) || active != null) {
            if (isOrderedBroadcast()) setResult(1, active == null ? "invalid probe or mode" : "busy", null);
            return;
        }
        active = this;
        ordered = isOrderedBroadcast();
        result = goAsync();
        long when = SystemClock.uptimeMillis() + Math.max(0, Math.min(3000, intent.getIntExtra("delay", 100)));
        main.postDelayed(() -> finish("timeout"), 9500);
        try {
            // Only names from phrase() can reach the private filesystem.
            File file = new File(context.getFilesDir(), name + ".wav");
            if (sample) {
                playSample(file, when);
                return;
            }
            if (synthesize) output = file;
            tts = new TextToSpeech(context.getApplicationContext(),
                status -> main.post(() -> prepare(status, text, when)));
        } catch (IOException | RuntimeException e) { finish("setup failed"); }
    }

    private boolean validSample(File file) {
        return file.isFile() && file.length() > 44 && file.length() <= 2000000;
    }

    private void playSample(File file, long when) throws IOException {
        if (!validSample(file)) { finish("missing or invalid sample"); return; }
        player = new MediaPlayer();
        player.setAudioAttributes(audio);
        player.setDataSource(file.getAbsolutePath());
        player.setOnErrorListener((p, what, extra) -> { finish("sample error"); return true; });
        player.setOnCompletionListener(p -> finish(null));
        player.setOnPreparedListener(p -> main.postAtTime(() -> {
            if (active != this) return;
            try { p.start(); }
            catch (RuntimeException e) { finish("playback failed"); }
        }, when));
        player.prepareAsync();
    }

    private void prepare(int status, String text, long when) {
        if (active != this) return;
        if (status != TextToSpeech.SUCCESS) { finish("TTS init failed"); return; }
        try {
            Locale hindi = Locale.forLanguageTag("hi-IN");
            Voice selected = null;
            for (Voice voice : tts.getVoices()) {
                if (!"hi".equals(voice.getLocale().getLanguage()) || voice.isNetworkConnectionRequired()
                    || voice.getFeatures().contains(TextToSpeech.Engine.KEY_FEATURE_NOT_INSTALLED)) continue;
                selected = voice;
                if (hindi.equals(voice.getLocale())) break;
            }
            if (selected == null || tts.setVoice(selected) != TextToSpeech.SUCCESS) {
                finish("offline Hindi voice unavailable");
                return;
            }
            tts.setAudioAttributes(audio);
            tts.setOnUtteranceProgressListener(new UtteranceProgressListener() {
                public void onStart(String id) {}
                public void onDone(String id) {
                    main.post(() -> finish(output == null || validSample(output) ? null : "empty sample"));
                }
                public void onError(String id) { main.post(() -> finish("TTS error")); }
                public void onStop(String id, boolean cancelled) { main.post(() -> finish("stopped")); }
            });
            main.postAtTime(() -> {
                if (active != this) return;
                try {
                    int code = output == null
                        ? tts.speak(text, TextToSpeech.QUEUE_FLUSH, new Bundle(), "probe")
                        : tts.synthesizeToFile(text, new Bundle(), output, "probe");
                    if (code != TextToSpeech.SUCCESS) finish("TTS rejected");
                } catch (RuntimeException e) { finish("TTS failed"); }
            }, when);
        } catch (RuntimeException e) { finish("voice setup failed"); }
    }

    private void finish(String error) {
        if (active != this) return;
        active = null;
        main.removeCallbacksAndMessages(null);
        try {
            if (tts != null) { tts.stop(); tts.shutdown(); }
            if (player != null) player.release();
        } finally {
            if (ordered) result.setResult(error == null ? 0 : 1, error == null ? "done" : error, null);
            result.finish();
        }
    }
}
