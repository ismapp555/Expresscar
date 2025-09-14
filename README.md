# Flutter Uber-Like App

This project is a Flutter application that replicates the core functionalities of a ride-sharing service like Uber. It uses Firebase for backend services and Google Maps for mapping and location services.

## Getting Started

### 1. Flutter Configuration

Ensure you have Flutter installed and configured on your machine. For more information, see the [Flutter documentation](https://flutter.dev/docs/get-started/install).

### 2. Firebase Setup

1.  **Create a Firebase Project:** Go to the [Firebase Console](https://console.firebase.google.com/) and create a new project.
2.  **Add Flutter Apps:** In your Firebase project, add a new Android app and a new iOS app. Follow the on-screen instructions to register your app. You will need the package name (`com.example.myapp`) and the iOS bundle ID.
3.  **Download Config Files:**
    *   **Android:** Download the `google-services.json` file and place it in the `android/app` directory.
    *   **iOS:** Download the `GoogleService-Info.plist` file and place it in the `ios/Runner` directory.

### 3. Google Maps API Setup

1.  **Enable APIs:** In the [Google Cloud Console](https://console.cloud.google.com/), enable the following APIs for your project:
    *   Maps SDK for Android
    *   Maps SDK for iOS
    *   Places API
    *   Directions API
    *   Distance Matrix API
2.  **Get API Key:** Create a new API key in the "Credentials" section of the Google Cloud Console.
3.  **Add API Key to Project:**
    *   **Android:** Add the API key to your `android/app/src/main/AndroidManifest.xml` file:

        ```xml
        <application ...>
            <meta-data android:name="com.google.android.geo.API_KEY"
                       android:value="YOUR_API_KEY"/>
            ...
        </application>
        ```

    *   **iOS:** Add the API key to your `ios/Runner/AppDelegate.swift` file:

        ```swift
        import UIKit
        import Flutter
        import GoogleMaps

        @UIApplicationMain
        @objc class AppDelegate: FlutterAppDelegate {
          override func application(
            _ application: UIApplication,
            didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
          ) -> Bool {
            GMSServices.provideAPIKey("YOUR_API_KEY")
            GeneratedPluginRegistrant.register(with: self)
            return super.application(application, didFinishLaunchingWithOptions: launchOptions)
          }
        }
        ```

### 4. Run the App

Once you have completed the setup, you can run the app using the following command:

```bash
flutter run
```
