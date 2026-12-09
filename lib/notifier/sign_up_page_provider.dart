import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class SignUpPageProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final formKey = GlobalKey<FormState>();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();
  String? email;
  String? password;
  String? confirmPassword;
  bool isLoading = false;

  @override
  void dispose() {
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  String? validateEmail(String? value) {
    value = value?.replaceAll(" ", "");
    if (value == null || value.trim().isEmpty) {
      return "Please enter a gmail";
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return "Please enter a valid gmail";
    }
    return null;
  }

  String? validatePassword(String? value) {
    value = value?.replaceAll(" ", "");
    if (value == null || value.trim().isEmpty) {
      return "Please enter a password";
    }
    if (!RegExp(r'^(?=.*[A-Z]).+$').hasMatch(value)) {
      return "Include uppercase";
    }
    if (!RegExp(r'^(?=.*[@$!%*?&]).+$').hasMatch(value)) {
      return "Include special character";
    }
    if (!RegExp(r'^[A-Za-z\d@$!%*?&]{8,}$').hasMatch(value)) {
      return "Password must be at least 8 characters";
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Please confirm your password";
    }
    if (value != password) {
      return "Passwords do not match";
    }
    return null;
  }

  Future<String> signUp() async {
    final hasInternet = await InternetConnection().hasInternetAccess;
    if (!hasInternet) {
      return 'No internet connection';
    }
    isLoading = true;
    notifyListeners();
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email!,
        password: password!,
      );
      return 'Registration successful';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        return 'Email is already registered';
      }
      if (e.code == 'invalid-email') {
        return 'Invalid email address';
      }
      if (e.code == 'weak-password') {
        return 'Password is too weak';
      }
      if (e.code == 'operation-not-allowed') {
        return 'Email/password sign up is disabled';
      }
      if (e.code == 'too-many-requests') {
        return 'Too many attempts. Please try again later';
      }
      return e.message ?? 'Registration failed';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<String> validateAndSignUp() async {
    if (!formKey.currentState!.validate()) {
      return '';
    }
    formKey.currentState!.save();
    final message = await signUp();
    return message;
  }
}