<div align="center">

# 🏍️ Kerala Bike Rental App



A cross-platform Flutter app for discovering, booking, and managing bike/scooter rentals — built around a Kozhikode, Kerala use case.

[![Flutter](https://img.shields.io/badge/Flutter-3.7+-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![Google Maps](https://img.shields.io/badge/Google_Maps-4285F4?style=for-the-badge&logo=googlemaps&logoColor=white)](https://developers.google.com/maps)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)
[![Status](https://img.shields.io/badge/status-prototype-orange?style=for-the-badge)](https://github.com/Fadil-Faisal/KeralaBikeRentalApp)

</div>

---

## 📖 About The Project

Renting a bike or scooter locally often means calling around or showing up in person with no idea what's actually available nearby. This app prototypes a mobile-first fix: a **map-driven discovery and booking flow** where users can see nearby bikes, check specs and battery status, book a slot with a transparent cost breakdown, and manage their rental history — all from one app.

It's built as a fully functional Flutter front-end with seeded sample data and mocked auth/payments, so the entire user journey (browse → book → manage → support) works end-to-end without needing a live backend.

> ℹ️ **Prototype status:** bike data is seeded locally, authentication is a local `SharedPreferences`-backed mock, and payments are simulated. See [Known Limitations](#-known-limitations).

---

## 🛠️ Built With

| Category | Stack |
|---|---|
| **Framework** | ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white) ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white) |
| **State Management** | Provider (`ChangeNotifier`) |
| **Maps & Location** | google_maps_flutter, geolocator, location |
| **Payments UI** | razorpay_flutter, flutter_credit_card |
| **ML** | google_mlkit_text_recognition (on-device text/ID recognition) |
| **UI & Animation** | google_fonts, carousel_slider, lottie, flutter_settings_ui |
| **Persistence** | shared_preferences |
| **Other** | image_picker, file_picker, pin_code_fields (OTP), country_picker, uuid, intl, http |
| **Platforms** | Android, iOS, Web, Windows, Linux, macOS |

---

## ✨ Key Features

- 🗺️ Interactive Google Map with live bike markers around Kozhikode
- 🔍 Browse bikes by brand and area, with images, specs, and battery info
- 📝 Animated booking flow — pickup/drop time, duration, and a full cost breakdown (service fee + GST)
- 📋 Rentals dashboard — Active / Completed / Cancelled bookings with battery, distance, and rating stats
- 🔐 Login/signup scaffold with local, offline-capable auth state
- 💳 Payment UI scaffolding (Razorpay, credit card entry) for the booking checkout flow
- 🆘 Support/FAQ screen and Material 3 theming throughout

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.7+ (verify with `flutter --version`)
- Android Studio or Xcode for mobile builds
- An Android/iOS device or emulator
- A Google Maps API key (for map functionality)

### Installation

```bash
# Clone the repo
git clone https://github.com/Fadil-Faisal/KeralaBikeRentalApp.git
cd KeralaBikeRentalApp

# Install dependencies
flutter pub get
```

### Configure Google Maps

- **Android**: add your API key as `com.google.android.geo.API_KEY` meta-data in `android/app/src/main/AndroidManifest.xml`
- **iOS**: add the API key in `AppDelegate`/`Info.plist` per the [`google_maps_flutter` setup guide](https://pub.dev/packages/google_maps_flutter)

Without a key, the map falls back to a blank/placeholder view — the rest of the app (lists, booking, rentals) still works with seeded data.

### Running the app

```bash
# Run on a connected device or emulator
flutter run -d <device-id>

# Build a release APK
flutter build apk --release
```

---

## 💻 Usage

**Quick walkthrough:**

1. Launch the app → lands on `/login`
2. Sign up or log in (local mock auth) to reach the home screen
3. Open the map to browse available bikes as markers around Kozhikode
4. Tap a bike → opens the booking screen: pick date/time, duration, and pickup/drop points
5. Review the cost breakdown (base rent + 5% service fee + 18% GST) and confirm
6. Check **My Rentals** for active, completed, and cancelled bookings
7. Visit **Support** for FAQs and contact info

**Adding routes**, e.g. in `lib/main.dart`:

```dart
routes: {
  '/login': (context) => const LoginScreen(),
  '/signup': (context) => const SignupScreen(),
  '/home': (context) => const HomeScreen(),
  '/bike_map': (context) => const BikeMapScreen(),
  '/profile': (context) => const ProfileScreen(),
},
```

---

## 🗺️ Roadmap

- [ ] Integrate a real backend (Firebase or REST API) for persistent users, bookings & payments
- [ ] Wire up an actual payment gateway (Razorpay/Stripe) end-to-end
- [ ] Add user profiles, reviews & ratings, and ride history export
- [ ] Improve map marker clustering and distance-based filtering
- [ ] Add widget/integration tests
- [ ] Localize to Malayalam and English
- [ ] Multi-city support and a fleet management dashboard for operators

See [open issues](https://github.com/Fadil-Faisal/KeralaBikeRentalApp/issues) for the full list.

---

## ⚠️ Known Limitations

- Bike data is seeded locally in `lib/services/bike_service.dart` — not connected to a live backend
- Authentication and payments are mocked for demo purposes
- Map features require a valid Google Maps API key and location permissions

---

## 🤝 Contributing

Contributions make open source great. Any input is appreciated!

1. Fork the project
2. Create your feature branch (`git checkout -b feat/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feat/amazing-feature`)
5. Open a Pull Request

Run the analyzer/formatter before submitting:

```bash
flutter analyze
flutter format .
```

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for details.

---

## 📬 Contact

**Fadil Faisal** — [GitHub](https://github.com/Fadil-Faisal)

Project Link: [https://github.com/Fadil-Faisal/KeralaBikeRentalApp](https://github.com/Fadil-Faisal/KeralaBikeRentalApp)

</div>
