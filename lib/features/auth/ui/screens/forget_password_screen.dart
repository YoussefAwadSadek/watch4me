import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:watch4me/core/localization/app_localizations.dart';
import 'package:watch4me/core/services/services_locator.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/features/auth/domain/usecase/reset_password_usecase.dart';

// --------------------------------- Colors -----------------------------------------
const Color kBackgroundColor = AppColors.surfaceColor;
const Color kYellowColor = AppColors.kYellowColor;
const Color kFieldColor = AppColors.fieldColor;
const Color kHintColor = AppColors.hintColor;

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isLoading = false;

// --------------------------------- Dispose ---------------------------------

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: buildAppBar(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),
                buildImage(),
                const SizedBox(height: 50),
                buildEmailField(),
                const SizedBox(height: 16),
                buildVerifyButton(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --------------------------------------------- App Bar -----------------------------------------
  AppBar buildAppBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppBar(
      backgroundColor: kBackgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: kYellowColor),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        l10n.forgetPassword,
        style: const TextStyle(
          color: kYellowColor,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ---------------------------------------- Image -------------------------------------
  Widget buildImage() {
    return Image.asset(
      'assets/Forgot password-bro 1.png',
      height: 450,
      fit: BoxFit.contain,
    );
  }

  // ---------------------------------------- Email Field ----------------------------------------

  Widget buildEmailField() {
    final l10n = AppLocalizations.of(context)!;

    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.done,
      cursorColor: kYellowColor,
      style: const TextStyle(
        color: AppColors.white,
        fontSize: 15,
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return l10n.pleaseEnterEmail;
        }

        final emailRegex = RegExp(
          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
        );

        if (!emailRegex.hasMatch(value.trim())) {
          return l10n.pleaseEnterValidEmail;
        }

        return null;
      },
      decoration: InputDecoration(
        hintText: l10n.email,
        hintStyle: const TextStyle(
          color: kHintColor,
          fontSize: 15,
        ),
        filled: true,
        fillColor: kFieldColor,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
        ),
        prefixIcon: buildEmailIcon(),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 0,
          minHeight: 0,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: kYellowColor,
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.red,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.red,
            width: 1,
          ),
        ),
      ),
    );
  }

  Widget buildEmailIcon() {
    return const Padding(
      padding: EdgeInsetsDirectional.only(start: 16, end: 10),
      child: Icon(Icons.mail_outline_rounded, size: 22, color: AppColors.muted),
    );
  }

  // ----------------------------------------- Verify Button -------------------------------------
  Widget buildVerifyButton() {
    final l10n = AppLocalizations.of(context)!;

    return SizedBox(
      height: 55,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _sendResetEmail,
        style: ElevatedButton.styleFrom(
          backgroundColor: kYellowColor,
          disabledBackgroundColor: kYellowColor.withValues(alpha: 0.6),
          foregroundColor: AppColors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.black,
                ),
              )
            : Text(
                l10n.verifyEmail,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

// --------------------------------- Firebase Logic ---------------------------------

  Future<void> _sendResetEmail() async {
    final l10n = AppLocalizations.of(context)!;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final email = _emailController.text.trim();

    setState(() {
      _isLoading = true;
    });

    try {
      await getIt<ResetPasswordUseCase>()(email);

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.passwordResetEmailSent,
          ),
          backgroundColor: AppColors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );

      await Future.delayed(
        const Duration(seconds: 2),
      );

      if (!mounted) return;

      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      String message;

      switch (e.code) {
        case 'invalid-email':
          message = l10n.invalidEmailAddress;
          break;

        case 'user-not-found':
          message = l10n.userNotFound;
          break;

        case 'network-request-failed':
          message = l10n.networkError;
          break;

        case 'too-many-requests':
          message = l10n.tooManyRequests;
          break;

        default:
          message = e.message ?? l10n.somethingWentWrong;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.somethingWentWrong,
          ),
          backgroundColor: AppColors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
