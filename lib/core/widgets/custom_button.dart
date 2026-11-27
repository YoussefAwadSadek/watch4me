import 'package:flutter/material.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/utils/app_styles.dart';

/// Full-width action button.
///
/// The filled (blush) style is for the main action on a screen; pass
/// [isOutlined] for secondary actions such as third-party sign-in.
class CustomButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  final String? iconPath;
  final bool isOutlined;

  const CustomButton({
    super.key,
    this.backgroundColor = AppColors.primaryYellow,
    required this.onPressed,
    required this.text,
    this.textColor = AppColors.onPrimary,
    this.iconPath,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final foreground = isOutlined ? AppColors.white : textColor;

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? AppColors.transparent : backgroundColor,
          foregroundColor: foreground,
          overlayColor: isOutlined ? AppColors.primary : AppColors.onPrimary,
          shadowColor: AppColors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: isOutlined
                ? const BorderSide(color: AppColors.stroke, width: 1.5)
                : BorderSide.none,
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconPath != null) ...[
              Image.asset(
                iconPath!,
                height: 22,
                // Single-color icons (like the Google "G") take the text color.
                color: isOutlined ? foreground : null,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
              const SizedBox(width: 12),
            ],
            Flexible(
              child: Text(
                text,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.buttonStyle.copyWith(color: foreground),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
