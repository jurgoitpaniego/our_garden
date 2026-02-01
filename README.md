# Our Garden

Firebase-ready Flutter scaffold with Realtime Database + Auth wired in.

## Features

- Firebase initialization using `firebase_options.dart`
- Realtime Database enabled with offline persistence
- Anonymous Auth available (not yet used in UI)

## Setup

1. Create a Firebase project.
2. Add iOS + Android apps in the Firebase console.
3. Download the config files:
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`
4. Update Firebase options in `lib/services/firebase_options.dart` if needed.
5. Enable Realtime Database and Authentication (anonymous) in Firebase.

## Realtime Database Structure

Define your own schema under `/` as needed. Firebase is ready to use.

## Run

```bash
flutter pub get
flutter run
```

## Notes

- Add your app logic in `lib/main.dart` and create feature-specific services.
