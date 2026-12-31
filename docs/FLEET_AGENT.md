# Fleet Agent on Android

Fleet Agent is part of **Open VTS**. All Android builds use the same launcher name and package `com.openvts.app`. The floating button is optional. It uses an Android overlay in the existing process.

Open **All apps → Fleet Agent** after a direct USER or SUBUSER sign-in. On the user home screen, Fleet Agent follows **Operations** when both are available. The home tile requires verified access to at least one supported tool. The server decides which tools the signed-in account may use. Demo and delegated sessions are excluded.

## Ask a question

1. Select **हिन्दी** for Hindi or **English** for English. Auto and additional recognition languages use the multilingual speech model. Install a matching offline Android text-to-speech voice for the best playback.
2. Tap the microphone in Fleet Agent to start a spoken conversation. You can also type a question. Typed questions never start the microphone.
3. To use the button outside the app, enable **Floating button** (फ़्लोटिंग बटन). Grant microphone access while using the app and allow Open VTS to display over other apps. Return to the app to complete setup.
4. Go Home. Drag the sound-wave button to a convenient position. Tap once and wait for the listening indicator. Ask a question directly. Only a small native panel opens. A floating session speaks its answer even if playback is muted for typed questions.
5. Ask a follow-up after the reply without tapping again. The floating panel shows the remaining seconds. After each spoken answer or clarification, both the panel and the in-app microphone wait up to 20 seconds for a reply. The timer starts after playback ends. If a question starts within the window, the agent can finish hearing it up to the normal utterance limit. Unrelated background conversation does not reset the timer. The first question has a shorter timeout. Vehicle control reviews end voice capture for manual confirmation. Tap **×**, press Home or lock the screen to end the conversation immediately. The button returns when the device is unlocked.
6. Long-press the button or disable the switch in Fleet Agent to remove it.

### Android behavior

There is no Fleet Agent service, wake-word detector, default assistant role, boot receiver, Quick Settings tile or idle microphone. A retained Flutter engine keeps the login and conversation available while the process lives. A shortcut tap opens only the native panel. The overlay can survive removing the main task from Recents, but Android can reclaim the process. After process death, a force stop, an update or a reboot, open Fleet Agent and enable the button again. Android can hide overlays over sensitive windows. See [Android overlay windows](https://developer.android.com/reference/android/view/WindowManager.LayoutParams#TYPE_APPLICATION_OVERLAY).

### Activity reports and controls

On accounts with R01 activity enabled, ask “मेरी गाड़ी कल कितने घंटे चली थी?”, “कल मेरी गाड़ी का कितने प्रतिशत उपयोग हुआ था?” or “कल मेरी गाड़ी का सारांश बताओ”. The time in motion excludes idling. R01 utilization divides recorded engine time by the eligible elapsed period and includes idling. Missing telemetry can reduce the recorded figures. Specify one historical date or answer the date question. The transcript is kept only for the active conversation. Your recognition language is saved on the phone.

“मेरी गाड़ी बंद कर दो” and “गाड़ी का फ्यूल लॉक खोल दो” offer a manual review in Open VTS. A voice request, the model, a spoken “yes” and the lock screen cannot send a vehicle command. A direct, approved USER with one assigned vehicle must open the review while unlocked, check the vehicle and operation, and tap **Confirm and send**. The server requires a supported active catalog entry and a recent valid zero-speed fix with ignition off for each check. The 20-second ticket is one-use and bound to the signed-in session. Submission is not a device acknowledgment. Check command history before retrying uncertain requests.

## Processing and privacy

- The visible panel records 16 kHz mono audio only after an explicit tap. A short in-memory buffer holds the start of a question while the local decoder loads. Recording pauses during server requests and spoken playback. Hindi uses Vosk and other supported languages use Whisper. The first use downloads and verifies model files. Allow time for that setup before speaking.
- No audio is sent to the Fleet Agent server or saved to files. The app sends the question text, IANA time zone, UI locale and applicable one-use continuation tokens through an authenticated JSON request. The backend may use a configured inference provider. The app holds no LLM credentials and does not log or save conversations.
- The app checks `GET /user/ai-agent/v1/availability` and uses `POST /user/ai-agent/v1/query`. Choices send empty text and both server tokens. Session changes discard pending responses. A 401 on a new read can trigger one availability check through the app’s shared session refresh flow. The original read can retry once after token rotation within the same login. Selections and manual vehicle commands never replay automatically.
- A disabled discovery result can also mean missing account access. A busy server or unavailable model can produce HTTP 503. The app distinguishes these from network loss and an answer indicating missing GPS or history data.

## Local device test

Start the latest OpenVTS v2.0 API with the assistant configured for an isolated test account. See the backend repository's `docs/AI_AGENT_OPERATIONS.md` for provider settings, reader roles, tool grants and readiness. The direct Nest API uses the origin without the public proxy's `/api` path.

```powershell
adb -s RECEIVER_SERIAL reverse tcp:4143 tcp:4143
flutter run -d RECEIVER_SERIAL --debug --dart-define=FLEET_TRACE=true
```

Use a dedicated test device or emulator when switching servers. In the Open VTS sign-in screen, open the server QR scanner, choose manual configuration and set the base URL to `http://127.0.0.1:4143`. Sign in with a simulated account. The debug network policy permits loopback. Reconnect the ADB reverse mapping after unplugging the phone. Restore the original server before using a real account. Android updates require the same signing certificate.

Check an unambiguous question, a numbered selection, a second question, an unavailable provider and logout during a pending request. Verify that the app uses the local day when asking about yesterday. Confirm that Android shows no active recording when just the icon is visible or after a dismissal.

## Two-phone acoustic test

Use a private room, two unlocked test phones and an approved account. Fleet Agent will speak the answers aloud. Install an offline Hindi text-to-speech voice on the speaker or use `-UseReceiverVoice` with PowerShell 7.4+ to synthesize fixed prompts on the receiver and copy them to the speaker.

```powershell
adb devices -l
flutter build apk --debug --dart-define=FLEET_TRACE=true
adb -s RECEIVER_SERIAL install --user 0 -r -t build/app/outputs/flutter-apk/app-debug.apk
.\tool\fleet_voice\speaker\build.ps1
```

Sign in directly as the test user, choose Hindi, enable the floating button and go Home. Replace the serial placeholders with the two authorized devices. For a single approved vehicle the following test requires a direct answer and a second answer without tapping again.

```powershell
.\tool\fleet_voice\test_phones.ps1 -Speaker SPEAKER_SERIAL -Receiver RECEIVER_SERIAL -Question dateOnly28 -ExpectDirectAnswer -FollowUpHours -FollowUpDelaySeconds 16 -UseReceiverVoice
```

The test checks the API target, verifies that speech alone cannot start the panel, taps the visible icon, waits for both HTTP and playback events, checks idle microphone state and removes the temporary helper. Use `-LocalFixture` with an isolated test account and the reverse mapping above. Compare the recognized question and report with the fleet view. A successful HTTP response alone does not validate a date or distance.

## Automated tests

```powershell
flutter test test/features/fleet_agent test/core/access/fleet_agent_access_test.dart
```
