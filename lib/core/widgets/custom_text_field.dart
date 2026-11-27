import 'package:flutter/material.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/utils/app_styles.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final IconData? icon;
  final IconData? prefixIcon;
  final String hintText;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    this.controller,
    this.icon,
    this.prefixIcon,
    required this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.textInputAction,
    this.validator,
  });

  OutlineInputBorder _border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      validator: validator,
      style: AppStyles.bodyStyle,
      decoration: InputDecoration(
        prefixIcon: (prefixIcon != null || icon != null)
            ? Padding(
                padding: const EdgeInsetsDirectional.only(start: 16, end: 10),
                child: Icon(prefixIcon ?? icon, size: 22),
              )
            : null,
        prefixIconConstraints: const BoxConstraints(minWidth: 0),
        // The icon lights up in blush while its field has focus.
        prefixIconColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.error)
              ? AppColors.error
              : states.contains(WidgetState.focused)
                  ? AppColors.primary
                  : AppColors.muted,
        ),
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: AppStyles.bodyStyle.copyWith(color: AppColors.muted),
        filled: true,
        fillColor: AppColors.fieldColor,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 16,
        ),
        errorStyle: const TextStyle(color: AppColors.error, fontSize: 13),
        border: _border(AppColors.stroke),
        enabledBorder: _border(AppColors.stroke),
        focusedBorder: _border(AppColors.primary, 1.5),
        errorBorder: _border(AppColors.error),
        focusedErrorBorder: _border(AppColors.error, 1.5),
      ),
    );
  }
}
