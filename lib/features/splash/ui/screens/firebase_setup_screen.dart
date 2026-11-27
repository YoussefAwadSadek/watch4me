import 'package:flutter/material.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/utils/app_assets.dart';

/// Shown instead of the app when no Firebase project is connected yet.
/// Sign-in, the wish list and history all need Firebase, so the app
/// explains how to connect one rather than crashing on start.
class FirebaseSetupScreen extends StatelessWidget {
  const FirebaseSetupScreen({super.key});

  static const _steps = [
    'Create a project at console.firebase.google.com and turn on '
        'Authentication (Email/Password and Google) and Cloud Firestore.',
    'In this project folder, run: flutterfire configure',
    'Restart the app.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(AppAssets.appLogo, height: 40),
                  const SizedBox(height: 32),
                  const Text(
                    'Connect Firebase to sign in',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.6,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'watch4me keeps accounts, wish lists and watch history in '
                    'Firebase. This build has no Firebase project connected '
                    'yet.',
                    style: TextStyle(
                      color: AppColors.muted,
                      fontSize: 15.5,
                      height: 1.55,
                    ),
                  ),
                  const SizedBox(height: 28),
                  for (var i = 0; i < _steps.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: AppColors.surface,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${i + 1}',
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: SelectableText(
                                _steps[i],
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 15,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
