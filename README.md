# watch4me

A Flutter movie app: browse films by genre, search, open full details, watch
trailers, and keep a personal wish list and watch history synced with Firebase.

## Features

- **Accounts:** sign up with name, phone and avatar; email log-in; Google
  sign-in; password reset by email. Logged-in users skip straight to the app.
- **Home:** a carousel of featured movies and lists by genre.
- **Search:** live search as you type.
- **Browse:** genre tabs with a movie grid for each.
- **Movie details:** poster, rating, runtime, likes, screenshots, summary,
  cast, genres and similar movies. Trailers play inside the app.
- **Profile:** wish list and watch history, edit profile, delete account.
- **Languages:** English and Arabic.

## Connect Firebase

Accounts, the wish list and history use Firebase Authentication and Cloud
Firestore. The repository ships **without** a Firebase project. Until one is
connected, the app opens on a "Connect Firebase" screen instead of crashing.

1. Create a project at [console.firebase.google.com](https://console.firebase.google.com).
2. In **Authentication → Sign-in method**, turn on **Email/Password** and
   **Google**.
3. Create a **Cloud Firestore** database, then paste the rules from
   `firestore.rules` into **Firestore → Rules** and publish them. They let
   each signed-in user read and write only their own `users/{uid}` data.
   Without a database, sign-up hangs on its spinner.
4. Install the FlutterFire CLI once: `dart pub global activate flutterfire_cli`
5. In this folder run `flutterfire configure` and pick your project. It
   writes `lib/firebase_options.dart`, `android/app/google-services.json` and
   the iOS/macOS `GoogleService-Info.plist`.
6. For Google sign-in on Android, add your app's SHA-1 fingerprint in the
   Firebase console (Project settings → Your apps).
7. For Google sign-in on iOS, add the `REVERSED_CLIENT_ID` from
   `GoogleService-Info.plist` as a URL scheme in `ios/Runner/Info.plist`.

The app IDs are `com.watch4me` (Android, iOS and macOS). Register the
same IDs in Firebase, or change them in the platform folders.

Android builds need `android/app/google-services.json`, because the Google
Services Gradle plugin requires it.

## Movie data

Movie lists, details and suggestions come from a public movie API (no key
needed). The base URL is in `lib/core/network/api_constants.dart`.

## Theme

The look is a velvet screening room lit by a warm projector glow.
`lib/core/theme/app_colors.dart` holds the palette and
`lib/core/theme/app_theme.dart` builds the app's `ThemeData`.

| Token        | Hex       | Used for                         |
| ------------ | --------- | -------------------------------- |
| `background` | `#1A0B12` | Screen background (velvet)       |
| `surface`    | `#26121B` | Sheets, cards, bottom bar        |
| `field`      | `#321A26` | Text inputs                      |
| `stroke`     | `#4A2637` | Borders and dividers             |
| `primary`    | `#FFB4A2` | Main actions, focus, selection   |
| `onPrimary`  | `#1A0B12` | Text on primary buttons          |
| `white`      | `#FBEFEA` | Primary text                     |
| `muted`      | `#B9939F` | Secondary text                   |
| `error`      | `#FF5C6C` | Errors and destructive actions   |

Text is set in [Readex Pro](https://fonts.google.com/specimen/Readex+Pro)
(Regular, Medium, SemiBold, Bold), bundled in `assets/fonts` under the SIL
Open Font License (`assets/fonts/OFL.txt`, also listed on the app's
licenses page). It covers both Latin and Arabic.

## Project structure

```
lib/
  core/
    app_routes/     navigation
    cubit/          app-wide state (language)
    localization/   English and Arabic strings
    network/        movie API client
    services/       dependency injection (get_it)
    theme/          colors and ThemeData
    utils/          assets, icons, styles, validators
    widgets/        shared widgets
  features/
    auth/           log in, register, reset password
    movies/         home, browse, search, profile tabs
    movie_details/  details screen and trailer player
    onboarding/
    splash/         splash and the Firebase setup screen
```

Each feature follows `data` / `domain` / `ui` layers with Cubits for state.

## Run it

```
flutter pub get
flutter run
```
