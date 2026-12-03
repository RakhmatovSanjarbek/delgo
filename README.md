# Delgo — Food Discovery App

Delgo is a Flutter mobile application for discovering restaurants, food categories, promotions and traditional dishes. The repository contains the mobile client, authentication flow and API-connected category data layer.

## Features
- Onboarding and splash screens.
- Phone-based sign-in and registration flow.
- Verification-code screen.
- Home screen with food categories.
- Restaurant, popular promotion and traditional-food sections.
- Category details.
- API-connected authentication and category data.
- State management with BLoC.
- Firebase initialization and Firebase Cloud Messaging integration.
- Light/dark theme assets and multilingual flag assets.

## Tech Stack
Flutter, Dart, Flutter BLoC, Dio, REST API, Firebase Core, Firebase Cloud Messaging, Freezed, JSON serialization, Lottie, Flutter SVG and Shared Preferences.

## Architecture
- lib/core/ — colors, constants, extensions, network and services
- lib/data/ — data sources, models, local lists and repositories
- lib/domain/ — entities and repository contracts
- lib/features/ — auth, dashboard, home, onboarding, profile and splash
- lib/main.dart — app initialization and dependency setup

## Getting Started
Requirements: Flutter SDK (Dart SDK ^3.8.1), Android Studio or Xcode, and Firebase project configuration.

```bash
git clone https://github.com/RakhmatovSanjarbek/delgo.git
cd delgo
flutter pub get
flutter run
```

## Firebase Setup
Configure Firebase for Android and iOS using your own Firebase project. Do not publish private service-account credentials or other secrets.

## Project Status
This repository is under development. Backend-dependent functionality requires the corresponding API service.
