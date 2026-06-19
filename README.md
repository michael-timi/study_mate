# Study Mate

A Flutter mobile app that helps students plan their study abroad journey — covering universities, scholarships, visas, and budgets.

## Features

- Firebase Authentication (email/password and Google Sign-In)
- University, scholarship, visa, and budget exploration
- Push notifications via Firebase Cloud Messaging
- Material Design UI with GetX state management

## Requirements

- [Flutter](https://docs.flutter.dev/get-started/install) 3.6+
- [Firebase](https://firebase.google.com/) project
- Android Studio / Xcode for platform builds

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/michael-timi/study_mate.git
cd study_mate
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

Firebase config files are **not** committed to the repository. Choose one option:

**Option A — Quick start (example placeholders):**

```bash
chmod +x scripts/setup_firebase_config.sh
./scripts/setup_firebase_config.sh
```

**Option B — Production setup (recommended):**

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

This generates `lib/firebase_options.dart`, `android/app/google-services.json`, and `ios/Runner/GoogleService-Info.plist`.

### 4. Run the app

```bash
flutter run
```

## Branching

| Branch | Purpose |
|--------|---------|
| `main` | Stable releases |
| `dev`  | Active development |

Open pull requests into `dev` for features and fixes. Merge `dev` → `main` for releases.

## CI/CD

GitHub Actions workflows:

| Workflow | Trigger | What it does |
|----------|---------|--------------|
| **CI** | Push/PR to `main` or `dev` | Format check, `flutter analyze`, tests, debug APK build |
| **CD** | Push to `main` or version tags (`v*.*.*`) | Release APK build; iOS build on tags |

### Release builds (optional secrets)

For signed release builds in CD, add these [repository secrets](https://docs.github.com/en/actions/security-for-github-actions/security-guides/using-secrets-in-github-actions):

| Secret | Description |
|--------|-------------|
| `FIREBASE_OPTIONS_DART` | Contents of `lib/firebase_options.dart` |
| `GOOGLE_SERVICES_JSON` | Contents of `android/app/google-services.json` |
| `GOOGLE_SERVICE_INFO_PLIST` | Contents of `ios/Runner/GoogleService-Info.plist` |

Without secrets, CD falls back to example config and produces debug builds.

## Project Structure

```
lib/
├── bindings/       # GetX dependency injection
├── controllers/    # Business logic controllers
├── route/          # App routing
├── services/       # API, auth, notifications
├── theme/          # App theming
├── utils/          # Validators and helpers
└── views/          # UI screens and widgets
```

## License

This project is open source. See [LICENSE](LICENSE) for details.
