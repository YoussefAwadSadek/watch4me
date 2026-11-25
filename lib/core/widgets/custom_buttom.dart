import 'package:flutter/material.dart';
import 'package:watch4me/core/theme/app_colors.dart';

/// Full-width action button.
///
/// The filled (blush) style is for the main action on a screen; pass
/// [isOutlined] for secondary actions such as "Back" or third-party sign-in.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.iconPath,
    this.isOutlined = false,
  });

  final String text;
  final VoidCallback onPressed;
  final String? iconPath;
  final bool isOutlined;

  @override
  Widget build(BuildContext context) {
    final foreground = isOutlined ? AppColors.white : AppColors.onPrimary;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? Colors.transparent : AppColors.primary,
          foregroundColor: foreground,
          overlayColor: isOutlined ? AppColors.primary : AppColors.onPrimary,
          shadowColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: isOutlined
                ? const BorderSide(color: AppColors.stroke, width: 1.5)
                : BorderSide.none,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (iconPath != null) ...[
              Image.asset(iconPath!, width: 20, height: 20, color: foreground),
              const SizedBox(width: 12),
            ],
            Flexible(
              child: Text(
                text,
                overflow: TextOverflow.ellipsis,
                // Weight comes from the theme's labelLarge (semi-bold).
                style: const TextStyle(fontSize: 16, letterSpacing: 0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
