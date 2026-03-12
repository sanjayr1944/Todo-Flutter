# Doctor Consultant App

A comprehensive Doctor Consultation and Appointment Booking Platform built with Flutter and GetX, supporting Clean Architecture layout.

## Features Supported
- **Patient Role**: Register, login, view dashboard, book appointments, chat, video call.
- **Doctor Role**: Register (needs approval), manage slots, view appointments, accept/reject, chat, video call.
- **Admin Role**: Monitor and approve doctors, block users, view all data.
- **State Management**: GetX
- **Backend**: Firebase Firestore, Auth, Storage
- **Calls**: ZegoCloud UIKit prebuilt calls (1-on-1 video).

## Architecture
The application uses **Clean Architecture** combined with **GetX State Management**:
- `lib/core`: Contains common shared resources such as Theme, Constants, Utils, and GetX Services.
- `lib/domain`: Contains core business logic (Entities, Repository Interfaces, UseCases).
- `lib/data`: Contains data access logic (Models, Remote Data Sources/Repositories Impl).
- `lib/presentation`: Contains UI components (Pages, Widgets, Controllers, Bindings).

## Setup Instructions
1. Follow the [Firebase Setup Guide](firebase_setup_guide.md) to initialize the backend.
2. Run `flutter pub get` to download dependencies.
3. Replace the `TODO: Insert Zego App ID` in `lib/presentation/pages/call_page.dart` with your actual Zego credentials if you wish to run video calls.
4. Run `flutter run`.

## Admin Creation
See [Sample Data Guide](sample_data.md) to manually create an admin account directly within Firebase Firestore.

## Third-Party Packages Used
- `get`, `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_messaging`, `firebase_storage`
- `zego_uikit_prebuilt_call`
- `intl`, `flutter_screenutil`, `cached_network_image`, `uuid`
