import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:watch4me/core/widgets/custom_buttom.dart';
import 'package:watch4me/core/widgets/step_indicator.dart';

void main() {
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

  testWidgets('StepIndicator announces the current step', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: StepIndicator(current: 3, total: 6)),
      ),
    );

    expect(find.bySemanticsLabel('Step 3 of 6'), findsOneWidget);
  });
}
