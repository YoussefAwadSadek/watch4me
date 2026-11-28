<p align="center">
  <img src="docs/screenshots/banner.jpg" alt="watch4me on three phones: a movie's details, the home screen, and a profile" width="100%">
</p>

<p align="center">
  A Flutter movie app: discover films by genre, search, watch trailers,<br>
  and keep a wish list and watch history synced to your account.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-FFB4A2?style=for-the-badge&logo=flutter&logoColor=FFB4A2&labelColor=26121B" alt="Flutter 3.x">
  <img src="https://img.shields.io/badge/Dart-3-FFB4A2?style=for-the-badge&logo=dart&logoColor=FFB4A2&labelColor=26121B" alt="Dart 3">
  <img src="https://img.shields.io/badge/Firebase-Auth%20%2B%20Firestore-FFB4A2?style=for-the-badge&logo=firebase&logoColor=FFB4A2&labelColor=26121B" alt="Firebase Auth and Firestore">
  <img src="https://img.shields.io/badge/State-Bloc%20%2F%20Cubit-FFB4A2?style=for-the-badge&labelColor=26121B" alt="Bloc / Cubit">
  <img src="https://img.shields.io/badge/Platform-Android-FFB4A2?style=for-the-badge&logo=android&logoColor=FFB4A2&labelColor=26121B" alt="Android">
</p>

---

## Features

**Accounts**

- Sign up with name, phone and an avatar; log in with email or Google
- Password reset by email
- Stays signed in: returning users go straight to Home

**Discover**

- Home with a featured carousel and rows for Action, Romance, Drama and Horror
- **See more** on any row opens every movie in that genre, loading more as you scroll
- Browse by genre tabs, and live search as you type

**Movie details**

- Poster, rating, runtime, likes, screenshots, summary, cast, genres and similar movies
- Trailers play inside the app
- Back and bookmark buttons stay pinned at the top while you scroll

**Your profile**

- Wish list and watch history, synced to your account with Cloud Firestore
- Edit your name, phone, avatar and language, or delete the account

**Languages:** English and Arabic, with a full right-to-left layout in Arabic. Switch on the log-in and sign-up screens or in Edit profile; the app remembers your choice.

## Screenshots

### Getting started

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/01-splash.jpg" width="190" alt="Splash screen"><br><sub>Splash</sub></td>
    <td align="center"><img src="docs/screenshots/02-onboarding.jpg" width="190" alt="Onboarding"><br><sub>Onboarding</sub></td>
    <td align="center"><img src="docs/screenshots/04-login.jpg" width="190" alt="Log in"><br><sub>Log in</sub></td>
    <td align="center"><img src="docs/screenshots/05-register.jpg" width="190" alt="Create an account"><br><sub>Create an account</sub></td>
  </tr>
</table>

### Discover

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/06-home.jpg" width="190" alt="Home"><br><sub>Home</sub></td>
    <td align="center"><img src="docs/screenshots/07-home-genres.jpg" width="190" alt="Genre rows on Home"><br><sub>Genre rows</sub></td>
    <td align="center"><img src="docs/screenshots/08-genre.jpg" width="190" alt="See more: every Romance movie"><br><sub>See more</sub></td>
    <td align="center"><img src="docs/screenshots/11-browse.jpg" width="190" alt="Browse by genre"><br><sub>Browse</sub></td>
  </tr>
</table>

### Search and movie details

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/12-search.jpg" width="190" alt="Live search"><br><sub>Search</sub></td>
    <td align="center"><img src="docs/screenshots/09-details.jpg" width="190" alt="Movie details"><br><sub>Movie details</sub></td>
    <td align="center"><img src="docs/screenshots/10-details-more.jpg" width="190" alt="Summary, cast and genres"><br><sub>Summary and cast</sub></td>
  </tr>
</table>

### Your profile

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/13-profile.jpg" width="190" alt="Profile with wish list"><br><sub>Profile</sub></td>
    <td align="center"><img src="docs/screenshots/14-edit-profile.jpg" width="190" alt="Edit profile with the language switch"><br><sub>Edit profile</sub></td>
    <td align="center"><img src="docs/screenshots/15-arabic.jpg" width="190" alt="Profile in Arabic, laid out right to left"><br><sub>In Arabic</sub></td>
  </tr>
</table>

## Tech stack

| Area | Tools |
| --- | --- |
| UI | Flutter, Material 3, custom velvet theme, Readex Pro |
| State | `flutter_bloc` (Cubits) |
| Dependency injection | `get_it` |
| Accounts and data | Firebase Authentication, Cloud Firestore, Google Sign-In |
| Movies | Public movie API over `http` (no key needed) |
| Trailers | `youtube_player_iframe` |
| Local storage | `shared_preferences` (onboarding seen) |

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x) and, for Android, Android Studio or the Android SDK.

```bash
git clone <your-repo-url> watch4me
cd watch4me
flutter pub get
```

Then connect your own Firebase project (below) and run:

```bash
flutter run
```

Without a Firebase project the app still starts, but opens on a **Connect Firebase** screen that explains these steps.

## Connect Firebase

Accounts, the wish list and history use Firebase. The repository ships **without** a Firebase project.

1. Create a project at [console.firebase.google.com](https://console.firebase.google.com).
2. In **Authentication → Sign-in method**, turn on **Email/Password** and **Google**.
3. Create a **Cloud Firestore** database. Open **Firestore → Rules**, paste the contents of [`firestore.rules`](firestore.rules) and publish. They let each signed-in user read and write only their own `users/{uid}` data. Without a database, sign-up hangs on its spinner.
4. Connect the app, either way:
    - **Android only:** add an Android app with package name `com.watch4me`, download `google-services.json`, and save it as `android/app/google-services.json`.
    - **All platforms:** install the CLI once with `dart pub global activate flutterfire_cli`, then run `flutterfire configure` in this folder. It writes `lib/firebase_options.dart` and the platform config files.
5. For Google sign-in on Android, add your SHA-1 and SHA-256 fingerprints in **Project settings → Your apps**. For a debug build, get them with:
    ```bash
    keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
    ```
6. For Google sign-in on iOS, add the `REVERSED_CLIENT_ID` from `GoogleService-Info.plist` as a URL scheme in `ios/Runner/Info.plist`.

`android/app/google-services.json` holds your project's API key and is listed in `.gitignore`, so it stays out of the repository.

## Project structure

Each feature is split into `data`, `domain` and `ui` layers, with Cubits for state.

```
lib/
├── core/
│   ├── app_routes/      navigation
│   ├── cubit/           app-wide state (language)
│   ├── localization/    English and Arabic strings
│   ├── network/         movie API client
│   ├── services/        dependency injection (get_it)
│   ├── theme/           colors and ThemeData
│   ├── utils/           assets, icons, styles, validators
│   └── widgets/         shared buttons, text fields, toggles
├── features/
│   ├── auth/            log in, register, reset password
│   ├── movies/          home, browse, search, profile, "See more" genres
│   ├── movie_details/   details screen and trailer player
│   ├── onboarding/
│   └── splash/          splash and the Connect Firebase screen
└── main.dart
```

## Design

A velvet screening room lit by a warm projector glow: one blush accent on deep wine tones. The palette lives in [`lib/core/theme/app_colors.dart`](lib/core/theme/app_colors.dart) and [`app_theme.dart`](lib/core/theme/app_theme.dart) builds the app's `ThemeData` from it.

| Swatch | Token | Hex | Used for |
| --- | --- | --- | --- |
| ![](https://img.shields.io/badge/%20-%20-1A0B12?style=flat-square) | `background` | `#1A0B12` | Screen background (velvet) |
| ![](https://img.shields.io/badge/%20-%20-26121B?style=flat-square) | `surface` | `#26121B` | Sheets, cards, bottom bar |
| ![](https://img.shields.io/badge/%20-%20-321A26?style=flat-square) | `field` | `#321A26` | Text inputs, stat tiles |
| ![](https://img.shields.io/badge/%20-%20-4A2637?style=flat-square) | `stroke` | `#4A2637` | Borders and dividers |
| ![](https://img.shields.io/badge/%20-%20-FFB4A2?style=flat-square) | `primary` | `#FFB4A2` | Main actions, focus, selection |
| ![](https://img.shields.io/badge/%20-%20-FBEFEA?style=flat-square) | `white` | `#FBEFEA` | Primary text |
| ![](https://img.shields.io/badge/%20-%20-B9939F?style=flat-square) | `muted` | `#B9939F` | Secondary text |
| ![](https://img.shields.io/badge/%20-%20-FF5C6C?style=flat-square) | `error` | `#FF5C6C` | Errors and destructive actions |

Text is set in [Readex Pro](https://fonts.google.com/specimen/Readex+Pro) (Regular, Medium, SemiBold, Bold), bundled in `assets/fonts`. It covers both Latin and Arabic.

## Tests

```bash
flutter test
```

Tests cover the Connect Firebase screen, shared buttons, the language switch (and that the choice is remembered), and paging on the genre screen (next page, stopping at the end, no duplicates).

## Credits

- Movie data and posters come from a public movie API; posters belong to their respective studios.
- [Readex Pro](https://fonts.google.com/specimen/Readex+Pro) is licensed under the SIL Open Font License; see [`assets/fonts/OFL.txt`](assets/fonts/OFL.txt).
- The forgot-password illustration is from [Storyset](https://storyset.com), recolored to match the app.
