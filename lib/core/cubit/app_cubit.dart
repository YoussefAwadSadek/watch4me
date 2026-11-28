import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppCubit extends Cubit<AppState> {
  /// Key under which the chosen language code ('en' or 'ar') is saved.
  static const String localeKey = 'app_locale';

  AppCubit({Locale locale = const Locale('en')})
      : super(AppState(locale: locale));

  /// The language saved by [changeLocale], or English the first time.
  static Future<Locale> savedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    return Locale(prefs.getString(localeKey) ?? 'en');
  }

  void changeTheme(ThemeMode theme) {
    emit(state.copyWith(themeMode: theme));
  }

  void changeLocale(Locale newLocale) {
    if (newLocale == state.locale) return;
    emit(state.copyWith(locale: newLocale));
    // Remember the choice for the next launch.
    SharedPreferences.getInstance()
        .then((prefs) => prefs.setString(localeKey, newLocale.languageCode));
  }
}

class AppState {
  final ThemeMode themeMode;
  final Locale locale;

  AppState({
    this.themeMode = ThemeMode.light,
    this.locale = const Locale('en'),
  });

  bool get isLight => themeMode == ThemeMode.light;

  bool get isDark => themeMode == ThemeMode.dark;

  bool get isEnglish => locale == const Locale('en');

  bool get isArabic => locale == const Locale('ar');

  AppState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
  }) {
    return AppState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }
}
