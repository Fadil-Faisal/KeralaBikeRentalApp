# Kerala Bike Rental App

A polished, mobile-first Flutter application that demonstrates a bike/scooter rental experience focused on Kozhikode (sample data). The app includes map-based bike discovery, a booking flow with cost breakdown, rentals management, profile & support screens, local persistence for demo data, and a simple authentication scaffold.

---

Table of contents
- About
- Key features
- Screenshots / Demo
- Tech stack
- Architecture & notable modules
- Getting started (setup & run)
- Configuration (Google Maps, permissions)
- Project structure (high level)
- How to use (quick walkthrough)
- Testing & quality
- Contributing
- Roadmap / Ideas
- License & contact

---

About
-----
Kerala Bike Rental is a Flutter-based prototype showcasing a bike/scooter rental experience tailored to Kerala (sample content for Kozhikode). It demonstrates:

- Map-driven bike discovery with markers
- Realistic sample bike data & filtering
- Animated, polished booking UI with cost breakdown (taxes, fees)
- Bookings & rentals management screens (active, completed, cancelled)
- Basic authentication state management (Provider)
- Local persistence of bike/booking data using SharedPreferences
- Support/FAQ screen and in-app UX polish (Google Fonts, Material 3 theming)

Key features
------------
- Discover available bikes on an interactive Google Map
- Browse bikes by brand and area with images, specs, and battery info
- Animated booking form including pickup/drop times, duration, and cost calculation
- Cost breakdown with service fees & GST calculation
- View active, completed, and cancelled rentals with details
- Simple authentication flow scaffold (login / signup)
- Local storage of bike data (SharedPreferences) for offline-like demos
- Clean UI using Google Fonts and Material 3 design tokens

Screenshots / Demo
------------------
Replace these placeholders with actual images or GIFs of the running app:

- App Home / Map view — shows bike markers clustered around Kozhikode
- Booking flow — bike summary, booking form, cost breakdown
- My Rentals — active and historical rentals
- Profile / Support screens

Tech stack
----------
- Flutter & Dart
- Provider (state management)
- google_maps_flutter (map & markers)
- location (user location)
- shared_preferences (local storage)
- google_fonts (typography)
- intl (date/time formatting)

Architecture & notable modules
------------------------------
- lib/main.dart — App entrypoint, routes & Provider setup
- lib/models/ — Domain models (BikeModel, RentalModel, enums)
- lib/services/
  - bike_service.dart — seeded bike dataset, filters, helpers
  - auth_service.dart — simple ChangeNotifier for auth state
  - payment_service.dart — payment calculation / mock payments
- lib/screens/
  - map/bike_map_screen.dart — Google Map screen with markers and booking navigation
  - booking/booking_screen.dart — Animated booking workflows and cost breakdown
  - rentals/my_rentals_screen.dart — Active/completed/cancelled rental views
  - auth/* — Login, Signup, Splash (UI scaffolding)
  - profile/, support/ — Profile management and support/FAQ
- lib/utils/ — colors, constants, helpers

Getting started (setup & run)
-----------------------------
Prerequisites
- Flutter SDK (recommended: Flutter 3.x or newer). Verify with:

```
flutter --version
```

- Android Studio or Xcode if building on mobile platforms
- An Android/iOS device or emulator
- Google Maps API key for map functionality

Steps
1. Clone the repo

```
git clone https://github.com/Fadil-Faisal/KeralaBikeRentalApp.git
cd KeralaBikeRentalApp
```

2. Install dependencies

```
flutter pub get
```

3. Provide Google Maps API key (see Configuration below)

4. Run the app

- On a connected Android device or emulator:

```
flutter run -d <device-id>
```

- Build an APK:

```
flutter build apk --release
```

Configuration (Google Maps, Permissions)
----------------------------------------
Maps
- google_maps_flutter requires platform API keys:
  - Android: Add your API key to android/app/src/main/AndroidManifest.xml as meta-data for com.google.android.geo.API_KEY (or via resources depending on project setup).
  - iOS: Add the API key to AppDelegate (or Info.plist) per google_maps_flutter instructions.

Location permission
- The app uses the location package to obtain device location. Ensure you add the required runtime permission declarations:
  - Android: android/app/src/main/AndroidManifest.xml -> ACCESS_FINE_LOCATION and/or ACCESS_COARSE_LOCATION
  - iOS: ios/Runner/Info.plist -> NSLocationWhenInUseUsageDescription (or NSLocationAlwaysUsageDescription if needed)

SharedPreferences
- No extra configuration needed. The app persists sample bike data in a local key (_bikesKey) to illustrate caching & state.

Note: If you don't set a Maps API key, the map will likely show a blank/placeholder area or an API warning. The rest of the app (lists, booking screens) will still function with seeded data.

Project structure (high level)
------------------------------
- lib/
  - main.dart
  - models/           // BikeModel, RentalModel, enums
  - services/         // bike_service.dart, auth_service.dart, payment_service.dart
  - screens/
    - auth/           // login, signup, splash
    - map/            // bike_map_screen.dart
    - booking/        // booking_screen.dart & confirmation
    - rentals/        // my_rentals_screen.dart
    - profile/ support/
  - utils/            // colors, constants, helper widgets
- android/, ios/, linux/  // platform folders

How to use (quick walkthrough)
------------------------------
- Launch the app -> (Initial route typically '/login')
- Sign up or log in (mock auth) to access the home screen
- Open the map to view available bikes as markers in Kozhikode (seeded dataset)
- Tap a bike marker or list item -> opens booking screen
  - Choose date/time, rental duration, pickup & drop locations
  - See cost breakdown including base rent, service fee (5%), and taxes (GST 18%)
  - Confirm booking -> booking confirmation
- Go to My Rentals to view Active / Completed / Cancelled rentals with stats like battery, distance, rating
- Access Support for FAQs and contact info

Testing & quality
-----------------
- Unit/UI tests are not included in the current repository snapshot. Consider adding:
  - Widget tests for booking form validation, cost calculations
  - Unit tests for bike_service filters & payment calculations
- Use Flutter's analyzer and formatters:

```
flutter analyze
flutter format .
```

Contributing
------------
Contributions are welcome! Suggested steps:
1. Fork the repository
2. Create a feature branch: git checkout -b feat/your-feature
3. Implement changes, add tests where possible
4. Commit & open a pull request with a clear description

Suggested improvements
- Integrate a real backend (Firebase / REST) for persistent users, bookings & payments
- Real payment gateway integration (Razorpay / Stripe / PayPal) for end-to-end payments
- Add user profiles, reviews & ratings, and ride history export
- Improve map marker clustering & filtering by distance
- Add integration & widget tests
- Localization for Malayalam & English

Roadmap / Ideas
---------------
- Backend API & user accounts
- Real-time bike availability using WebSocket or polling
- Fleet management dashboard for operators
- Multi-city support & search by district
- Subscription plans and loyalty program

Known limitations
-----------------
- The current repository supplies seeded bike data (see lib/services/bike_service.dart) — not connected to a real backend
- Mocked payment and auth flows for demo purposes
- Map API key and location permission necessary for full map features

License & contact
-----------------
- License: Add your chosen license file (e.g., MIT) to the repository root to clarify reuse terms.
- Maintainer: Fadil-Faisal (GitHub: Fadil-Faisal)
- For issues and feature requests: use the repository Issues tab

Quick reference commands
------------------------
- Get dependencies:

```
flutter pub get
```
- Run on connected device:

```
flutter run
```
- Run on specific device:

```
flutter run -d <device-id>
```
- Analyze:

```
flutter analyze
```
- Format:

```
flutter format .
```

--

This README was generated and will be committed to the repository root as README.md.