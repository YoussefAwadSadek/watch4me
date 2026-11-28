import 'package:flutter/material.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:animate_do/animate_do.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:watch4me/core/app_routes/app_routes.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/utils/app_assets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> _checkUserStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final onboardingSeen = prefs.getBool('onboarding_seen') ?? false;
    final user = FirebaseAuth.instance.currentUser;

    if (!mounted) return;

    if (user != null) {
      Navigator.pushReplacement(
        context,
        AppRoutes.mainLayout(),
      );
    } else if (onboardingSeen) {
      Navigator.pushReplacement(
        context,
        AppRoutes.login(),
      );
    } else {
      Navigator.pushReplacement(
        context,
        AppRoutes.onboarding1(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: DecoratedBox(
        // A soft projector glow behind the logo. Both colors are opaque so
        // the gradient fades evenly instead of brightening mid-way.
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.12),
            radius: 0.75,
            colors: [
              Color.lerp(AppColors.background, AppColors.primary, 0.13)!,
              Color.lerp(AppColors.background, AppColors.primary, 0.04)!,
              AppColors.background,
            ],
            stops: const [0, 0.55, 1],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ZoomIn(
                  duration: const Duration(seconds: 2),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Hero(
                          tag: "logo",
                          child: Image.asset(AppAssets.appLogo, width: 168),
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          'watch4me',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -1.2,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              FadeInUp(
                onFinish: (direction) {
                  Future.delayed(
                    const Duration(seconds: 1),
                    _checkUserStatus,
                  );
                },
                delay: const Duration(seconds: 2),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Text(
                    AppLocalizations.of(context)!.tagline,
                    style:
                        const TextStyle(color: AppColors.muted, fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
