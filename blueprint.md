
# Blueprint: Flutter Uber-Like App

## 1. Overview

This document outlines the architecture and implementation plan for a Flutter-based ride-sharing application, similar to Uber. The app will leverage Firebase for backend services and the Google Maps API for location and mapping functionalities.

**Core Functionalities:**

*   **User Roles:** Separate interfaces and logic for Passengers and Drivers.
*   **Authentication:** Email/password and social login via Firebase Auth.
*   **Mapping:** Real-time location tracking, route preview, and interactive map UI.
*   **Ride Cycle:** Request, acceptance, real-time tracking, and completion.
*   **Payments:** Simulated fare calculation and ride history.
*   **Profiles:** User and driver profile management.

**Technology Stack:**

*   **Frontend:** Flutter
*   **Backend:** Firebase (Authentication, Firestore, Storage)
*   **Mapping:** Google Maps Platform (Maps SDK, Places API, Directions API)
*   **State Management:** Provider
*   **Routing:** go_router

## 2. Data Model (Firestore)

### `users` Collection

*   `id`: (Document ID) Unique user ID from Firebase Auth.
*   `name`: `String`
*   `email`: `String`
*   `role`: `String` ("passenger" or "driver")
*   `vehicleInfo`: `Map` (optional, for drivers)
    *   `make`: `String`
    *   `model`: `String`
    *   `year`: `int`
    *   `licensePlate`: `String`
    *   `category`: `String` ("Confort", "inCarLux", "Berline")

### `rides` Collection

*   `id`: (Document ID) Unique ride ID.
*   `passengerId`: `String` (references `users` collection)
*   `driverId`: `String` (optional, references `users` collection)
*   `pickup`: `Map`
    *   `address`: `String`
    *   `latitude`: `double`
    *   `longitude`: `double`
*   `dropoff`: `Map`
    *   `address`: `String`
    *   `latitude`: `double`
    *   `longitude`: `double`
*   `fare`: `double`
*   `status`: `String` ("requested", "accepted", "in-progress", "completed", "cancelled")
*   `createdAt`: `Timestamp`
*   `updatedAt`: `Timestamp`

### `driver_locations` Collection

*   `driverId`: (Document ID) Unique driver ID.
*   `position`: `GeoPoint`
*   `updatedAt`: `Timestamp`

## 3. Application Flow

### Passenger Flow

1.  **Onboarding/Login:** User signs up or logs in.
2.  **Map Screen:** Displays the map with the user's current location.
3.  **Ride Request:**
    *   User searches for pickup and drop-off locations (Places Autocomplete).
    *   App displays the route on the map (Directions API).
    *   App suggests a fare.
    *   User requests the ride, creating a new document in the `rides` collection with `status: "requested"`.
4.  **Driver Matching:** App searches for available drivers.
5.  **Real-Time Tracking:**
    *   Once a driver accepts, the passenger can see the driver's location in real-time.
    *   The app listens to the `driver_locations` collection for updates.
6.  **Ride Completion:** Passenger receives a notification when the ride is completed.
7.  **Ride History:** User can view their past rides.

### Driver Flow

1.  **Onboarding/Login:** Driver signs up or logs in.
2.  **Vehicle Information:** Driver provides vehicle details during onboarding.
3.  **Availability:** Driver can toggle their availability status.
4.  **Ride Requests:** When available, the driver sees nearby ride requests on the map.
5.  **Ride Acceptance:**
    *   Driver accepts a ride.
    *   The `rides` document is updated with the `driverId` and `status: "accepted"`.
6.  **In-Progress:**
    *   Driver starts the ride, updating the `rides` status to `"in-progress"`.
    *   The app updates the driver's location in the `driver_locations` collection every 2-3 seconds.
7.  **Ride Completion:** Driver marks the ride as complete, updating the `rides` status to `"completed"`.
8.  **Earnings:** Driver can view their earnings summary.

## 4. UI/UX Design

*   **Theme:** Uber-inspired light theme.
    *   `background`: `Color(0xFFFFFFFF)` (White)
    *   `primary`: `Color(0xFF212121)` (Dark Gray)
    *   `secondary`: `Color(0xFFFFC107)` (Yellow)
    *   `text`: `Color(0xFF000000)` (Black)
*   **Typography:** Roboto or Inter font family.
*   **Layout:** Clean, modern, and intuitive.
*   **Widgets:**
    *   Rounded `ElevatedButton` with icons.
    *   `Card` for displaying information.
    *   `BottomSheet` for contextual actions.

## 5. Project Structure

```
lib/
|-- core/
|   |-- theme/
|   |   |-- app_theme.dart
|   |-- router/
|   |   |-- app_router.dart
|   |-- services/
|   |   |-- location_service.dart
|   |   |-- places_service.dart
|-- features/
|   |-- auth/
|   |   |-- data/
|   |   |   |-- models/
|   |   |   |   |-- user_model.dart
|   |   |   |-- services/
|   |   |   |   |-- auth_service.dart
|   |   |-- presentation/
|   |   |   |-- screens/
|   |   |   |   |-- login_screen.dart
|   |   |   |   |-- signup_screen.dart
|   |   |   |-- widgets/
|   |-- home/
|   |   |-- presentation/
|   |   |   |-- screens/
|   |   |   |   |-- home_screen.dart
|   |-- map/
|   |   |-- presentation/
|   |   |   |-- screens/
|   |   |   |   |-- map_screen.dart
|   |   |   |-- widgets/
|   |   |   |   |-- vehicle_selection.dart
|   |-- profile/
|   |   |-- presentation/
|   |   |   |-- screens/
|   |   |   |   |-- profile_screen.dart
|-- main.dart
```

## 6. Current Progress

*   **Project Structure:** Created the basic folder structure for the app.
*   **Authentication:**
    *   Set up Firebase Authentication.
    *   Created `AuthService` to handle login, signup, and user state.
    *   Implemented login and signup screens.
*   **Navigation:**
    *   Configured `go_router` for navigation.
    *   Created a splash screen.
    *   Implemented a home screen with a bottom navigation bar.
    *   Set up redirects for authenticated and unauthenticated users.
*   **Theming:**
    *   Created a `AppTheme` with light and dark themes.
    *   Used `google_fonts` for typography.
*   **Map Screen:**
    *   Integrated Google Maps.
    *   Added a search bar and a "Select Vehicle" button.
*   **Profile Screen:**
    *   Created a basic profile screen with a logout button.
*   **Widgets:**
    *   Created a `VehicleSelectionWidget` as a bottom sheet.
