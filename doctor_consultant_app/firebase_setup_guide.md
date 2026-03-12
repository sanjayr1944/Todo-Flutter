# Firebase Setup Guide

Follow these steps to connect your Flutter application to Firebase.

## Prerequisites
- [Firebase CLI](https://firebase.google.com/docs/cli) installed (`npm install -g firebase-tools`).
- Logged into Firebase CLI (`firebase login`).
- [FlutterFire CLI](https://firebase.flutter.dev/docs/cli/) installed (`dart pub global activate flutterfire_cli`).

## Steps
1. Navigate to the project directory: `cd doctor_consultant_app`
2. Run `flutterfire configure` to create the Firebase project and connect it automatically.
   - When prompted, create a new project (e.g., `doctor-consultant-app`).
   - Select the platforms required: Android, iOS, Web.
   - This command will automatically generate `lib/firebase_options.dart`.

3. Go to the [Firebase Console](https://console.firebase.google.com/).
4. Select your newly created project.

### Enabled Services Setup
- **Authentication**: Go to Build > Authentication. Enable "Email/Password" sign-in method.
- **Firestore Database**: Go to Build > Firestore Database. Click "Create database", choose production mode, and set your location.
- **Storage**: Go to Build > Storage. Enable the storage.

### Firestore Rules (Development)
You can configure basic secure rules from the Firebase console (Firestore > Rules):

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null; // Only authenticated users
    }
  }
}
```

5. Go to `lib/main.dart` and uncomment the Firebase initialization code block:
   ```dart
   import 'firebase_options.dart';
   ...
   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
   ```
