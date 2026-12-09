import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

enum EditingField { name, phone }

class ProfilePageProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _imagePicker = ImagePicker();
  String? get profilePhoto => _auth.currentUser?.photoURL;
  String? get displayName => _auth.currentUser?.displayName;
  String? get email => _auth.currentUser?.email;
  String? get phoneNumber => _auth.currentUser?.phoneNumber;
  File? selectedProfileImage;
  bool isUploadingProfilePhoto = false;
  final formKey = GlobalKey<FormState>();
  final TextEditingController editController = TextEditingController();
  EditingField? editingField;
  String? savedName;
  String? savedPhone;
  bool isSaving = false;
  String? verificationId;
  bool isSendingOtp = false;
  bool isVerifyingOtp = false;
  final TextEditingController otpController = TextEditingController();
  @override
  void dispose() {
    editController.dispose();
    otpController.dispose();
    super.dispose();
  }

  Future<String> pickProfileImage() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (image == null) {
      return 'No image found';
    }
    selectedProfileImage = File(image.path);
    notifyListeners();
    return await saveProfileImage();
  }

  Future<String> saveProfileImage() async {
    if (selectedProfileImage == null) {
      return 'Please select an image';
    }
    final user = _auth.currentUser;
    if (user == null) {
      return 'User not signed in';
    }
    isUploadingProfilePhoto = true;
    notifyListeners();
    try {
      final reference = _storage
          .ref()
          .child('profilePictures')
          .child(user.uid)
          .child('profile.jpg');
      await reference.putFile(selectedProfileImage!);
      final downloadUrl = await reference.getDownloadURL();
      await user.updatePhotoURL(downloadUrl);
      await user.reload();
      selectedProfileImage = null;
      return 'Profile picture updated';
    } on FirebaseException catch (e) {
      return e.message ?? 'Failed to update profile picture';
    } catch (e) {
      return 'Failed to update profile picture';
    } finally {
      isUploadingProfilePhoto = false;
      notifyListeners();
    }
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name';
    }
    if (value.trim().length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  Future<String> updateName(String newName) async {
    final user = _auth.currentUser;
    if (user == null) {
      return 'User not signed in';
    }
    try {
      await user.updateDisplayName(newName.trim());
      await user.reload();
      notifyListeners();
      return 'Name updated successfully';
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Failed to update name';
    } catch (e) {
      return 'Failed to update name';
    }
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a phone number';
    }
    if (!RegExp(r'^\+[1-9]\d{7,14}$').hasMatch(value.trim())) {
      return 'Enter a valid phone number with country code';
    }
    return null;
  }

  Future<String> sendPhoneOtp() async {
    final user = _auth.currentUser;
    if (user == null) {
      return 'User not signed in';
    }
    final phone = savedPhone;
    if (phone == null || phone.isEmpty) {
      return 'Please enter a phone number';
    }
    isSendingOtp = true;
    notifyListeners();
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phone,
        verificationCompleted: (PhoneAuthCredential credential) {
          // We'll handle automatic verification later.
        },
        verificationFailed: (FirebaseAuthException e) {
          isSendingOtp = false;
          notifyListeners();
        },
        codeSent: (String verificationId, int? resendToken) {
          this.verificationId = verificationId;
          isSendingOtp = false;
          notifyListeners();
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          this.verificationId = verificationId;
        },
      );
      return 'OTP sent successfully';
    } on FirebaseAuthException catch (e) {
      isSendingOtp = false;
      notifyListeners();
      return e.message ?? 'Failed to send OTP';
    } catch (e) {
      isSendingOtp = false;
      notifyListeners();
      return 'Failed to send OTP';
    }
  }

  Future<String> verifyPhoneOtp() async {
    final user = _auth.currentUser;
    if (user == null) {
      return 'User not signed in';
    }
    if (verificationId == null) {
      return 'Please request OTP first';
    }
    if (otpController.text.trim().isEmpty) {
      return 'Please enter the OTP';
    }
    isVerifyingOtp = true;
    notifyListeners();
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId!,
        smsCode: otpController.text.trim(),
      );
      await user.updatePhoneNumber(credential);
      await user.reload();
      verificationId = null;
      otpController.clear();
      return 'Mobile number updated successfully';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-verification-code') {
        return 'Invalid OTP';
      }
      if (e.code == 'credential-already-in-use') {
        return 'This mobile number is already linked to another account';
      }
      if (e.code == 'provider-already-linked') {
        return 'A mobile number is already linked to this account';
      }
      return e.message ?? 'Failed to verify mobile number';
    } catch (e) {
      return 'Failed to verify mobile number';
    } finally {
      isVerifyingOtp = false;
      notifyListeners();
    }
  }

  Future<String> save() async {
    if (!formKey.currentState!.validate()) {
      return '';
    }
    formKey.currentState!.save();
    isSaving = true;
    notifyListeners();
    try {
      switch (editingField) {
        case EditingField.name:
          return await updateName(savedName!);
        case EditingField.phone:
          return await sendPhoneOtp();
        case null:
          return 'Nothing to update';
      }
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  void clearEditController() {
    editController.clear();
    savedName = null;
    savedPhone = null;
    editingField = null;
  }

  void clearOtpController() {
    otpController.clear();
    verificationId = null;
  }
}
