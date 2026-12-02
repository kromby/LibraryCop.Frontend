# LibraryCop Frontend

A Flutter app that serves small libraries in Iceland with an intuitive interface for searching, scanning, borrowing, and returning books. Supports iOS, Android, Web, Windows, macOS, and Linux from a single codebase, with barcode scanning, secure token storage, Firebase analytics, and offline-friendly architecture.

> **Status:** Portfolio piece. Maintained as a CV and EMBA showcase, not as production software.

## Tech Stack

- Flutter 3.x with Dart
- Cross-platform: iOS, Android, Web, Windows, macOS, Linux
- `flutter_barcode_scanner` for QR/barcode integration
- `flutter_secure_storage` for credential management
- `jwt_decoder` for token parsing
- Firebase (Core, Crashlytics, Analytics)
- `flutter_dotenv` for environment configuration

## Architecture

This is the client layer of the Bókasapp system. It communicates with the [Backend API](https://github.com/kromby/LibraryCop.Backend) for book data, user management, and borrow/return workflows. For the full system architecture, see the backend repository.

### Screen Flow

- `InitialWidget` > Splash and startup logic
- `AuthWidget` > Login and token management
- `HomeWidget` > Dashboard with search, scan, register, borrow, return screens

## Related Repositories

- [Backend](https://github.com/kromby/LibraryCop.Backend) - C# .NET 6 REST API on Azure Functions
- [Web](https://github.com/kromby/LibraryCop.Web) - SvelteKit landing page and admin surface

## Local Development

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.x or later)
- [Firebase CLI](https://firebase.google.com/docs/cli)
- Xcode (macOS/iOS development)
- Android Studio or Android SDK (Android development)

### Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/kromby/LibraryCop.Frontend
   cd LibraryCop.Frontend
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Create `PROD.env` in the project root. This file is not committed. Example:
   ```
   API_PATH=http://localhost:7251
   API_CODE=
   QR_SCANNER=true
   
   # Firebase credentials
   FIREBASE_API_KEY_WEB=your-key
   FIREBASE_API_KEY_ANDROID=your-key
   FIREBASE_API_KEY_IOS=your-key
   FIREBASE_APP_ID=1:your-id
   FIREBASE_MSG_SENDER_ID=your-sender-id
   FIREBASE_PROJECT_ID=your-project
   FIREBASE_MEASUREMENT_ID=G-your-id
   ```

4. Configure Firebase (creates platform-specific config files):
   ```bash
   flutterfire configure
   ```
   When prompted to override `_firebase_options`, select **NO** (the file is configured to use `PROD.env`).

5. Run the app:
   ```bash
   flutter run
   ```

6. Run tests:
   ```bash
   flutter test
   ```

## Key Features

- **Barcode scanning**: QR and barcode scanning for fast book lookup
- **Cross-platform**: Single codebase for iOS, Android, Web, Windows, macOS, and Linux
- **Secure token storage**: JWT tokens stored securely using `flutter_secure_storage`
- **Firebase analytics and crash reporting**: Built-in telemetry and error tracking
- **Offline-first architecture**: Graceful handling of intermittent connectivity
- **Icelandic-first UX**: Optimized for library workflows in Iceland

## Known Limitations and Tradeoffs

- **Hardcoded Icelandic UI**: All strings and workflows are Icelandic. Production would adopt `flutter_localizations` and `intl` for multi-language support.
- **No JWT refresh tokens**: Tokens expire after 7 days with no refresh mechanism. Production would use short-lived access tokens with refresh token rotation.
- **Minimal unit test coverage**: Testing focuses on critical paths. Full test coverage would be required for production.
- **Firebase configuration in env file**: Firebase keys are environment-based rather than backend-managed. Production would secure these server-side.
- **Single API endpoint**: The app targets one backend instance. Production would support multiple environments (dev, staging, prod) with environment switching.

## License

MIT License. Copyright (c) 2023 Guðjón Karl.

## Contact

Questions or feedback? Reach out at gudjon@noona.app.
