import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class SignInPageProvider extends ChangeNotifier {
  SignInPageProvider() {
    initializeGoogleSignIn();
  }
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool isLoading = false;
  bool isLoadingGoogle = false;
  String? email;
  String? password;
  final formKey = GlobalKey<FormState>();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  @override
  void dispose() {
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }

  Future<void> initializeGoogleSignIn() async {
    await _googleSignIn.initialize();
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

  Future<String> signIn() async {
    final hasInternet = await InternetConnection().hasInternetAccess;
    if (!hasInternet) {
      return 'No internet connection';
    }
    isLoading = true;
    notifyListeners();
    try {
      await _auth.signInWithEmailAndPassword(
        email: email!,
        password: password!,
      );
      return 'Signed in successfully';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'No account found with this email';
      }
      if (e.code == 'wrong-password') {
        return 'Incorrect password';
      }
      if (e.code == 'invalid-email') {
        return 'Invalid email address';
      }
      if (e.code == 'invalid-credential') {
        return 'Invalid email or password';
      }
      if (e.code == 'user-disabled') {
        return 'This account has been disabled';
      }
      if (e.code == 'too-many-requests') {
        return 'Too many attempts. Please try again later';
      }
      return e.message ?? 'Sign in failed';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<String> validateAndSignIn() async {
    if (!formKey.currentState!.validate()) {
      return '';
    }
    formKey.currentState!.save();
    final message = await signIn();
    if (message == 'Signed in successfully') {
      formKey.currentState!.reset();
    }
    return message;
  }

  Future<String> googleSignIn() async {
    final hasInternet = await InternetConnection().hasInternetAccess;
    if (!hasInternet) {
      return 'No internet connection';
    }
    isLoadingGoogle = true;
    notifyListeners();
    try {
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      await _auth.signInWithCredential(credential);
      return 'Signed in successfully';
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return 'Google sign in cancelled';
      }
      return 'Google sign in failed';
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Google sign in failed';
    } catch (e) {
      return 'Google sign in failed';
    } finally {
      isLoadingGoogle = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
