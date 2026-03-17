# Tech App

A production-ready Flutter mobile application showcasing Clean Architecture, GetX state management, Firebase Authentication (Phone OTP), API integration, and Push Notifications.

## Features

- **Splash & Onboarding:** Sleek animations using PageView to introduce the app.
- **Authentication:** Phone number + OTP based authentication supported by Firebase.
- **Dashboard:** Fetches dynamic product data from `dummyjson.com` and displays an elegant list.
- **Minigame:** "Guess the Price" feature utilizing the API data interactively.
- **Push Notifications:** Firebase Cloud Messaging (FCM) configured to handle foreground and background notifications.

## Architecture & Structure

This project follows **Clean Architecture** patterns to keep business logic independent of UI and frameworks.

```
lib/
├── core/
│   ├── network/      # API clients (Dio)
│   ├── routes/       # GetX Routing paths and pages
│   ├── services/     # FCM and third-party services
│   ├── theme/        # App UI Theme (Material 3)
│   └── utils/        # Helper functions, Validators
├── data/
│   ├── datasources/  # Remote & Local data sources implementations
│   ├── models/       # Data representation and JSON Serialization
│   └── repositories/ # Implementations of domain repositories
├── domain/
│   ├── entities/     # Application core business objects
│   ├── repositories/ # Interfaces for repositories
│   └── usecases/     # Business logic interactors
├── presentation/
│   ├── bindings/     # GetX Dependency Injection setup
│   ├── controllers/  # GetX Logic controllers
│   ├── pages/        # Flutter UI Screens
│   └── widgets/      # Reusable UI components
└── main.dart
```

## Setup Instructions

### 1. Prerequisites
- Flutter SDK (latest stable)
- Dart SDK
- Node.js (for Firebase CLI, optional but recommended)

### 2. Install Dependencies
Run the following in the project root:
```bash
flutter pub get
```

### 3. Generate JSON Serializable Files
If making modifications to models, run the build runner:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Firebase Setup (Crucial Step)

The project heavily relies on Firebase for Authentication, Firestore databases, and FCM Push Notifications. You *must* link this project to your Firebase Console.

1. **Install Firebase CLI:**
   ```bash
   npm install -g firebase-tools
   ```
2. **Login to Firebase:**
   ```bash
   firebase login
   ```
3. **Configure FlutterFire:** Run the following command and select your project, Android, and iOS options.
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   *This will generate the `firebase_options.dart` file inside your `lib/` folder.*

4. **Enable Services in Firebase Console:**
   - **Authentication:** Enable "Phone" as a sign-in provider. *Add test numbers in the console if you plan to test without a real SMS.*
   - **Firestore Database:** Create a Cloud Firestore database in "Test Mode".
   - **Cloud Messaging:** Ensure FCM API is enabled.

5. **Update `main.dart`:**
   Uncomment the Firebase Initialization line in `lib/main.dart`:
   ```dart
   import 'firebase_options.dart';
   ...
   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
   ```

### 5. Run the Application
```bash
flutter run
```

## API Details
- **Endpoint Used:** `https://dummyjson.com/products`
- **Method:** `GET`
- **Description:** Fetches a paginated list of products containing details, pricing, discount percentages, and image URLs. Parses data down through the `DioClient` to the domain `Product` entity.

## Assumptions
- For SMS Authentication, default Google validation methods applied. Real verification may require testing on an actual physical device rather than an emulator to bypass Recaptcha.
- App responsiveness is configured using `flutter_screenutil` to scale dynamically from a baseline layout (390 x 844 logical pixels).
