# watch4me

A personal movie discovery and watchlist app built with Flutter.

## Screens

- **Splash**: the watch4me mark and wordmark on a velvet background, then it moves on to login.
- **Login**: email and password, Google sign-in, and an English/Arabic switch.
- **Onboarding (6 steps)**: discover movies, explore genres, build watchlists, rate and review.

## Theme

The look is a velvet screening room lit by a warm projector glow. All colors live in
`lib/core/theme/app_colors.dart`, and `lib/core/theme/app_theme.dart` builds the app's
`ThemeData` from them.

| Token        | Hex       | Used for                         |
| ------------ | --------- | -------------------------------- |
| `background` | `#1A0B12` | Screen background (velvet)       |
| `surface`    | `#26121B` | Bottom sheets                    |
| `field`      | `#321A26` | Text inputs, language switch     |
| `stroke`     | `#4A2637` | Borders and dividers             |
| `primary`    | `#FFB4A2` | Main actions, focus, selection   |
| `onPrimary`  | `#1A0B12` | Text on primary buttons          |
| `white`      | `#FBEFEA` | Primary text                     |
| `muted`      | `#B9939F` | Secondary text                   |
| `error`      | `#FF5C6C` | Validation errors                |

Text is set in [Readex Pro](https://fonts.google.com/specimen/Readex+Pro) through the
`google_fonts` package. It covers both Latin and Arabic.

## Project structure

```
lib/
  core/
    app_assets/     asset paths
    app_provider/   theme and locale state (provider)
    app_routes/     route helpers
    theme/          colors and ThemeData
    widgets/        shared widgets (buttons, text fields, step indicator)
  localization/     English and Arabic strings
  modules/
    splashScreen/
    login/
    onBoarding/screens/
```

## Run it

```
flutter pub get
flutter run
```
