# Kostlich Customer App - Setup Guide

This guide will help you set up and run the Kostlich Customer mobile application on your local development environment.

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (version 3.2.6 or higher)
    - Download from: https://flutter.dev/docs/get-started/install
    - Verify installation: `flutter doctor`

- **Dart SDK** (comes with Flutter)

- **Android Studio** (for Android development)
    - Android SDK
    - Android SDK Platform-Tools
    - Android Emulator or Physical Device

- **Xcode** (for iOS development - macOS only)
    - Xcode 14.0 or later
    - CocoaPods: `sudo gem install cocoapods`

- **VS Code** or **Android Studio** (recommended IDEs)

- **Git** (for version control)

## 🚀 Installation Steps

### 1. Clone the Repository

```bash
git clone <repository-url>
cd Go4Food-3.1/customer
```

### 2. Install Flutter Dependencies

```bash
flutter pub get
```

### 3. Install iOS Dependencies (macOS only)

```bash
cd ios
pod install
cd ..
```

## 🔥 Firebase Configuration

### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or select an existing one
3. Enable the following services:
    - **Authentication** (Email, Phone, Google, Apple)
    - **Cloud Firestore** (Database)
    - **Cloud Storage** (File Storage)
    - **Cloud Messaging** (Push Notifications)

### Step 2: Configure Firebase for Android

1. In Firebase Console, click "Add app" → Select Android
2. Register app with package name: `com.go4food.customers`
3. Download `google-services.json`
4. Place it in: `android/app/google-services.json`

### Step 3: Configure Firebase for iOS

1. In Firebase Console, click "Add app" → Select iOS
2. Register app with bundle ID: `com.go4food.customers`
3. Download `GoogleService-Info.plist`
4. Place it in: `ios/Runner/GoogleService-Info.plist`

### Step 4: Update Firebase Options

1. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```

2. Configure Firebase:
   ```bash
   flutterfire configure
   ```

3. This will automatically update `lib/firebase_options.dart` with your Firebase credentials.

**Note:** If you're using placeholder values in `firebase_options.dart`, you must replace them with actual Firebase credentials.

## 🗺️ Google Maps Configuration

### Android Setup

1. Get Google Maps API Key from [Google Cloud Console](https://console.cloud.google.com/)
2. Enable the following APIs:
    - Maps SDK for Android
    - Maps SDK for iOS
    - Places API
    - Directions API
    - Geocoding API

3. Update `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_GOOGLE_MAPS_API_KEY" />
   ```

### iOS Setup

1. Update `ios/Runner/AppDelegate.swift` or `ios/Runner/AppDelegate.m`:
   ```swift
   GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_API_KEY")
   ```

2. Or add to `ios/Runner/Info.plist`:
   ```xml
   <key>GMSApiKey</key>
   <string>YOUR_GOOGLE_MAPS_API_KEY</string>
   ```

## 📱 Platform-Specific Configuration

### Android Configuration

1. **Update `android/app/build.gradle`**:
    - Ensure `minSdkVersion` is at least 21
    - Set `targetSdkVersion` to 33 or higher
    - Verify `compileSdkVersion` is 33 or higher

2. **Update `android/app/src/main/AndroidManifest.xml`**:
    - Verify app label: `android:label="Kostlich Customer"`
    - Check all required permissions are included

3. **Signing Configuration** (for release builds):
    - Create keystore file
    - Update `android/key.properties` with your signing details

### iOS Configuration

1. **Update Bundle Identifier**:
    - Open `ios/Runner.xcodeproj` in Xcode
    - Set Bundle Identifier to: `com.go4food.customers`

2. **Update App Display Name**:
    - In Xcode, set Display Name to: "Kostlich Customer"

3. **Configure Signing**:
    - Select your development team in Xcode
    - Enable automatic signing or configure manual signing

4. **Update Info.plist**:
    - Add required permissions (Location, Camera, Photo Library, etc.)

## 🎨 Assets Configuration

Ensure all assets are properly placed:

```
assets/
├── icons/          # SVG icons
├── images/         # Images and SVGs
├── animation/      # GIF animations
├── logo/           # App logos
└── splashvideo/    # Video files (splashvideo.mp4, introvideo.mp4)
```

**Important:** Video files should be:
- Format: MP4
- Codec: H.264 (for maximum compatibility)
- Recommended: No audio track for autoplay compatibility

## 🔐 Environment Variables

### Firebase Configuration
- Update `lib/firebase_options.dart` with your Firebase project credentials

### Payment Gateway Keys
- Stripe keys are configured via Firebase Admin Panel
- Razorpay keys are configured via Firebase Admin Panel
- Other payment gateways configured in Firebase

## 🏃 Running the App

### Check Connected Devices

```bash
flutter devices
```

### Run on Android

```bash
flutter run
```

Or specify a device:
```bash
flutter run -d <device-id>
```

### Run on iOS (macOS only)

```bash
flutter run
```

### Run on Web

```bash
flutter run -d chrome
```

### Build Release APK (Android)

```bash
flutter build apk --release
```

### Build Release IPA (iOS)

```bash
flutter build ios --release
```

## 📦 Project Structure

```
lib/
├── app/
│   ├── modules/          # Feature modules
│   ├── routes/           # App routing
│   ├── models/           # Data models
│   └── widget/           # Reusable widgets
├── constant/             # Constants and configurations
├── services/             # Services (localization, etc.)
├── themes/               # App themes and colors
├── utils/                # Utility functions
├── payments/             # Payment integrations
└── main.dart            # App entry point
```

## 🎨 Theme Configuration

The app uses a blue color scheme. Colors are defined in:
- `lib/themes/app_theme_data.dart`

**Color Scheme:**
- Primary Blue: `#4DBFE0`
- Light Blue: `#E0F4FA`
- Dark Blue: `#066E8F`
- Accent Blue: `#088FBF`



## 📚 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Google Maps Flutter Plugin](https://pub.dev/packages/google_maps_flutter)
- [GetX Documentation](https://pub.dev/packages/get)

## 🆘 Support

If you encounter any issues during setup:
1. Check Flutter doctor: `flutter doctor -v`
2. Verify all dependencies are installed
3. Ensure Firebase and Google Maps are properly configured
4. Check device/emulator is connected and authorized


