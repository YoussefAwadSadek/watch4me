import 'package:flutter/material.dart';
import 'package:watch4me/core/app_assets/app_assets.dart';
import 'package:watch4me/core/theme/app_colors.dart';
import 'package:watch4me/core/widgets/custom_buttom.dart';
import 'package:watch4me/core/widgets/custom_text_field.dart';
import 'package:watch4me/modules/login/language_switch.dart';
import 'package:watch4me/modules/login/on_divider_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isPasswordHidden = true;
  final bool _isEnglish = true;

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Enter your password';
    if (value.length < 6) return 'Use at least 6 characters';
    return null;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),

                // ───── Header: logo + language ─────
                Row(
                  children: [
                    Hero(
                      tag: "logo",
                      child: Image.asset(
                        AppAssets.appLogo,
                        height: 36,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const Spacer(),
                    LanguageSwitch(
                      isEnglish: _isEnglish,
                      onChanged: (value) {},
                    ),
                  ],
                ),
                const SizedBox(height: 56),

                Text(
                  'Welcome back',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.white,
                    fontSize: 32,
                    letterSpacing: -0.8,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Log in to pick up your watchlist where you left it.',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 36),

                CustomTextField(
                  controller: _emailController,
                  hintText: 'Email',
                  prefixIcon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 16),

                // ───── Password ─────
                CustomTextField(
                  controller: _passwordController,
                  hintText: 'Password',
                  prefixIcon: Icons.lock_outline_rounded,
                  obscureText: _isPasswordHidden,
                  textInputAction: TextInputAction.done,
                  validator: _validatePassword,
                  suffixIcon: IconButton(
                    tooltip: _isPasswordHidden
                        ? 'Show password'
                        : 'Hide password',
                    onPressed: () =>
                        setState(() => _isPasswordHidden = !_isPasswordHidden),
                    icon: Icon(
                      _isPasswordHidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.muted,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () {
                      // _onForgetPasswordPressed
                    },
                    child: const Text('Forgot password?'),
                  ),
                ),
                const SizedBox(height: 20),

                CustomButton(
                  text: 'Log in',
                  onPressed: () {
                    // implement login logic here
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (_) => const HomeScreen()),
                    // );
                  },
                ),
                const SizedBox(height: 28),

                const OnDividerWidget(),
                const SizedBox(height: 28),
                CustomButton(
                  text: 'Continue with Google',
                  onPressed: () {},
                  iconPath: AppAssets.google,
                  isOutlined: true,
                ),
                const SizedBox(height: 32),

                // ───── New here? Create an account ─────
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'New here?',
                      style: TextStyle(color: AppColors.muted, fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Create an account'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
