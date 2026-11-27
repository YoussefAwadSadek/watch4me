import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:watch4me/features/auth/domain/usecase/google_login_usecase.dart';
import 'package:watch4me/features/auth/domain/usecase/login_usecase.dart';
import 'package:watch4me/features/auth/domain/usecase/reset_password_usecase.dart';

import 'package:watch4me/features/auth/ui/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;
  final GoogleLoginUseCase googleLoginUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;

  LoginCubit({
    required this.loginUseCase,
    required this.googleLoginUseCase,
    required this.resetPasswordUseCase,
  }) : super(LoginInitial());

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }
    if (!RegExp(r'^[\w.\-+]+@[\w\-]+\.[\w\-.]+$').hasMatch(value.trim())) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  Future<void> loginWithEmail() async {
    if (!formKey.currentState!.validate()) return;

    emit(LoginLoading());
    try {
      await loginUseCase(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      emit(LoginSuccess());
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure(errorMessage(e)));
    } catch (e) {
      emit(LoginFailure('Something went wrong, please try again'));
    }
  }

  Future<void> loginWithGoogle() async {
    emit(LoginLoading());
    try {
      await googleLoginUseCase();
      emit(LoginSuccess());
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        emit(LoginInitial());
      } else {
        emit(LoginFailure('Google sign in failed'));
      }
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure(errorMessage(e)));
    } catch (e) {
      emit(LoginFailure('Something went wrong, please try again'));
    }
  }

  Future<void> sendPasswordResetEmail() async {
    final email = emailController.text.trim();
    if (validateEmail(email) != null) {
      emit(LoginFailure('Please enter a valid email first'));
      return;
    }

    emit(LoginLoading());
    try {
      await resetPasswordUseCase(email);
      emit(PasswordResetEmailSent(email));
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure(errorMessage(e)));
    }
  }

  String errorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'This email address is not valid';
      case 'user-disabled':
        return 'This account has been disabled';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Wrong email or password';
      case 'too-many-requests':
        return 'Too many attempts, please try again later';
      case 'network-request-failed':
        return 'Network error, please check your connection';
      case 'operation-not-allowed':
        return 'This sign in method is disabled';
      default:
        return 'Authentication failed';
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
