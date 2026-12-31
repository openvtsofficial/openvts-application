# Open VTS · GPS Tracking Application Source Code

Build a fleet tracking app for **Android and iOS** with the **MIT-licensed Flutter source** for Open VTS. Connect to your own server, show each customer their vehicles and give dispatchers a live map, trip history and geofence reports on their phones.

**[Get the Flutter source](https://github.com/openvtsofficial/openvts-application/archive/refs/heads/main.zip)** · [Google Play](https://play.google.com/store/apps/details?id=com.openvts.app) · [App Store](https://apps.apple.com/in/app/open-vts/id6801566438) · [Build a branded app without code](https://github.com/openvtsofficial/openvts-app-builder)

<p align="center">
  <img src="docs/images/open-vts-fleet-map.webp" width="30%" alt="Open VTS Android live map with vehicles grouped by running, stopped and inactive status">
  <img src="docs/images/open-vts-vehicle-details.webp" width="30%" alt="A selected GT06 vehicle with distance, engine hours and trip replay controls">
  <img src="docs/images/open-vts-iphone-dashboard.webp" width="30%" alt="Open VTS iPhone dashboard showing active vehicles, users and licenses">
</p>

*Inside the [Open VTS mobile app](https://openvts.io/product/vehicle-tracking-application) — live map, vehicle details and the administrator dashboard.*

## What happened to the delivery van?

A customer calls about a late delivery. The van is online, but its marker hasn't moved. A tracker can send a heartbeat while its last valid GPS position is several minutes old. Open VTS keeps those times separate so a dispatcher can tell how recent the location really is.

| Question from dispatch | Where to look |
| --- | --- |
| Which vehicle is closest? | Open the live map, filter the fleet by status and select a vehicle to see its last position. |
| Did it reach the depot? | Replay the trip and check the geofence report for entry and exit times. |
| How far did it travel today? | Check the vehicle's daily distance and engine hours, then open the distance report for a longer period. |

Available views depend on the user's permissions and the data the tracker sends. The [single-vehicle tracking guide](docs/SINGLE_VEHICLE_TRACKING.md) explains how the app handles delayed positions, reconnects and live updates during replay.

## Connect to your own GPS tracking server

[Open VTS](https://openvts.io/product/vehicle-tracking-software) is enterprise-grade, self-hosted GPS software. Install it on premises or on a cloud server you control. Your trackers send data to that server, and the mobile app shows the vehicles assigned to the signed-in account.

**[Download free GPS tracking software for up to 50 vehicles](https://openvts.io/download)**. The [free plan](https://openvts.io/pricing) has no expiry. You provide the server, devices and connectivity.

1. Open your Open VTS web login page and find the connection QR code.
2. Scan it from the mobile login screen, or enter the full API URL manually, such as `https://fleet.example.com/api`.
3. Sign in with an account on that installation. Select a vehicle you know and compare its position and GPS time with the web map.

The QR code sets the server address. You still sign in with your own credentials. See [server URL and QR setup](docs/SERVER_URL_QR.md) for supported formats.

## Run the Flutter mobile application from source

[Fleet Agent](docs/FLEET_AGENT.md) runs inside **Open VTS**. Keep the Android application ID `com.openvts.app` for development and release builds. Eligible users will find Fleet Agent after Operations on the home screen. On a shared test phone, install only for the intended Android profile.

The [locked dependencies](pubspec.lock) require Flutter 3.35 or newer and Dart 3.9 or newer in the 3.x series. Connect an Android device or start an iOS simulator. For iOS builds, use [Xcode on macOS](https://docs.flutter.dev/deployment/ios).

```sh
git clone https://github.com/openvtsofficial/openvts-application.git
cd openvts-application
cp .env.example .env
flutter pub get
flutter run
```

To set a default server before launch, edit `API_BASE_URL` in `.env` before running `flutter run`. You can also choose the server at sign-in. The app bundles this file, so keep passwords and private keys out of it.

### Where to customize the app

- **Change the language** with the globe on the sign-in or home screen. Search by native name, English name or language tag. All 29 web languages work offline once installed. The device remembers the selection across sign-ins.
- **Maintain translations** in the [Flutter catalogs](lib/l10n) and [language registry](lib/core/localization/app_language.dart). Use the web tags `zh-Hans` and `pt-BR` for account settings and the base codes `zh` and `pt` for Flutter. The account settings API currently excludes Nigerian Pidgin, Lithuanian and Latvian, so those selections stay on the device. After editing translations, run `flutter gen-l10n` and `flutter test test/l10n` to check coverage, variables, validation and language switching.
- **Change the map experience** in the [live map module](lib/features/live_map). Use the [vehicle tracking tests](test/features/live_map/live_map_single_vehicle_widget_test.dart) to check that switching vehicles preserves the right map view.
- **Add a fleet report** in the [reports workspace](lib/features/user/screens/reports). Check the [Open VTS API reference](https://openvts.io/resources/api-reference) for the data your server exposes.
- **Change the brand** with [Open VTS Studio](https://studio.openvts.io/). Set the app name, logos, launcher icon and server URL, then export the configured Flutter project.

The [MIT license](LICENSE) covers this mobile application source code. Keep the copyright and license notice with redistributed copies. The server has separate licensing and ships as an installable package.

## Try a fleet before you buy hardware

Use the [Virtual GPS Device Farm](https://github.com/openvtsofficial/gps-device-virtual-farm) to register a small group of simulated GT06 trackers on your test server. Sign in as a customer and check that only their assigned vehicles appear.

For a video telematics demo, [turn an Android phone into a virtual dashcam](https://github.com/openvtsofficial/virtual-dashcam) and request a live feed from a compatible JT808 and JT1078 platform.
