import 'package:flutter/material.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/widgets/custom_buttom.dart';
import 'package:watch4me/core/widgets/step_indicator.dart';
import 'package:watch4me/modules/onBoarding/screens/onboarding4_screen.dart';
import 'package:watch4me/modules/onBoarding/screens/onboarding6_screen.dart';
// import 'package:provider/provider.dart';

// import '../../../core/app_provider/app_provider.dart';
import '../../../localization/app_localizations.dart';

class onBoarding5 extends StatelessWidget {
  const onBoarding5({super.key});

  @override
  Widget build(BuildContext context) {
    //var theme = Theme.of(context);
    //var provider = Provider.of<AppProvider>(context);
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/onboarding5.png',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
          // Fade the poster into velvet so the sheet rises out of it.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0, 0.18, 0.4, 0.7],
                colors: [
                  Color(0x991A0B12),
                  Color(0x001A0B12),
                  Color(0x661A0B12),
                  AppColors.background,
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const StepIndicator(current: 5, total: 6),
                    const SizedBox(height: 24),
                    Text(
                      l10n.rateReviewAndLearn,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            fontSize: 28,
                            letterSpacing: -0.6,
                            height: 1.2,
                            color: AppColors.white,
                          ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      l10n.rateReviewAndLearnDescription,
                      style: const TextStyle(
                        fontSize: 15.5,
                        height: 1.55,
                        color: AppColors.muted,
                      ),
                    ),

                    const SizedBox(height: 32),

                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: l10n.back,
                            isOutlined: true,
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const onBoarding4(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: CustomButton(
                            text: l10n.next,
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const onBoarding6(),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
