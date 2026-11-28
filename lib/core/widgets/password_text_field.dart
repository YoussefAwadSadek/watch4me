import 'package:flutter/material.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/widgets/custom_text_field.dart';

class PasswordTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String hintText;
  final String? Function(String?)? validator;

  const PasswordTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.validator,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _isObscured = true;

  void _toggleVisibility() => setState(() => _isObscured = !_isObscured);

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: widget.controller,
      hintText: widget.hintText,
      icon: Icons.lock_outline_rounded,
      obscureText: _isObscured,
      validator: widget.validator,
      suffixIcon: IconButton(
        tooltip: _isObscured
            ? AppLocalizations.of(context)!.showPassword
            : AppLocalizations.of(context)!.hidePassword,
        icon: Icon(
          _isObscured
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: AppColors.muted,
        ),
        onPressed: _toggleVisibility,
      ),
    );
  }
}
