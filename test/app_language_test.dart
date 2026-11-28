import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:watch4me/core/cubit/app_cubit.dart';
import 'package:watch4me/core/widgets/language_toggle.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('the chosen language is saved and restored on the next launch',
      () async {
    expect(await AppCubit.savedLocale(), const Locale('en'));

    final cubit = AppCubit();
    cubit.changeLocale(const Locale('ar'));
    expect(cubit.state.isArabic, isTrue);

    await Future<void>.delayed(Duration.zero); // let the save finish
    expect(await AppCubit.savedLocale(), const Locale('ar'));
  });

  testWidgets('tapping the language toggle switches English and Arabic',
      (tester) async {
    final cubit = AppCubit();
    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: const MaterialApp(
          home: Scaffold(body: Center(child: AppLanguageToggle())),
        ),
      ),
    );

    await tester.tap(find.byType(LanguageToggleButton));
    await tester.pumpAndSettle();
    expect(cubit.state.isArabic, isTrue);

    await tester.tap(find.byType(LanguageToggleButton));
    await tester.pumpAndSettle();
    expect(cubit.state.isEnglish, isTrue);
  });
}
