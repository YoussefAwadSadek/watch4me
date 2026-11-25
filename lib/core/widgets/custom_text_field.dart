import 'package:flutter/material.dart';
import 'package:watch4me/core/theme/app_colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.controller,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onFieldSubmitted,
  });

  final String hintText;
  final IconData prefixIcon;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onFieldSubmitted;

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
      onFieldSubmitted: onFieldSubmitted,

      style: const TextStyle(color: AppColors.white, fontSize: 16),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.field,
        hintText: hintText,
        hintStyle: const TextStyle(color: AppColors.muted, fontSize: 16),
        prefixIcon: Padding(
          padding: const EdgeInsetsDirectional.only(start: 18, end: 10),
          child: Icon(prefixIcon, size: 22),
        ),
        // The icon lights up in blush while its field has focus.
        prefixIconColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.error)
              ? AppColors.error
              : states.contains(WidgetState.focused)
              ? AppColors.primary
              : AppColors.muted,
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 12,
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
