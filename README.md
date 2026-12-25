# rider_firebase_oak

Study project from November 2023 to January 2024: a list of riders in Cloud Firestore
(add, search, edit, delete) with generic list widgets, and a file upload to Firebase Storage.

Not maintained. Written with Flutter 3.16.0. Last checked in December 2026 with Flutter 3.47.5: analysis and test pass.
The web build fails, because this old version of the Firebase packages no longer compiles for the web.
Android, iOS and desktop builds were not tried again. It does not start on Windows or Linux: `lib/firebase_options.dart` has no entry for them.

## Run

You need your own Firebase project with Firestore and Storage.

1. Copy `firebase.env.example.json` to `firebase.env.json` (ignored by git) and fill in the values of your project.
2. Start the Storage emulator of the Firebase CLI on port 9199 (`firebase init emulators`, then `firebase emulators:start --only storage`). The app always uses the emulator for files, but the real Firestore.
3. Run the app:

```sh
flutter pub get
flutter run --dart-define-from-file=firebase.env.json
```

The app has no login. Firestore rules that let it work let everybody else in too, so use it only with test data
and close the rules afterwards.

## Test

```sh
flutter test
```
