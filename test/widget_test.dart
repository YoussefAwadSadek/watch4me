import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:watch4me/core/cubit/app_cubit.dart';
import 'package:watch4me/core/widgets/custom_button.dart';
import 'package:watch4me/main.dart';

void main() {
  testWidgets('Without Firebase the app explains how to connect it',
      (tester) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => AppCubit(),
        child: const Watch4meApp(firebaseReady: false),
      ),
    );

    expect(find.text('Connect Firebase to sign in'), findsOneWidget);
  });

  test('The bundled font license is packaged as an asset', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final license = await rootBundle.loadString('assets/fonts/OFL.txt');
    expect(license, contains('SIL OPEN FONT LICENSE Version 1.1'));
  });

  testWidgets('CustomButton shows its label and handles taps', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(text: 'Log in', onPressed: () => taps++),
        ),
      ),
    );

    expect(find.text('Log in'), findsOneWidget);
    await tester.tap(find.text('Log in'));
    expect(taps, 1);
  });
}
