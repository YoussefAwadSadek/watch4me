import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:watch4me/core/app_assets/app_assets.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/modules/login/login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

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
                        Text(
                          'watch4me',
                          style: Theme.of(context).textTheme.displaySmall
                              ?.copyWith(
                                color: AppColors.white,
                                fontSize: 40,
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
                  Future.delayed(const Duration(seconds: 1), () {
                    if (context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return const LoginScreen();
                          },
                        ),
                        // TODO: Implement navigation to the next screen after the splash screen.
                        // MaterialPageRoute(
                        //   builder: (context) {
                        //     return const OnboardingScreen();
                        //   },
                        // ),
                      );
                    }
                  });
                },
                delay: const Duration(seconds: 2),
                child: const Padding(
                  padding: EdgeInsets.only(bottom: 40),
                  child: Text(
                    'Movies, picked for you.',
                    style: TextStyle(color: AppColors.muted, fontSize: 15),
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
