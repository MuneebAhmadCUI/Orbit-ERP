import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:erp_mobile/services/local_profile_store.dart';
import 'package:erp_mobile/views/home_shell.dart';
import 'package:erp_mobile/views/auth/login_screen.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final isLoading = false.obs;

  // 1. Register Account with Full Name, Email, Password
  Future<void> register(String fullName, String email, String password) async {
    try {
      isLoading.value = true;
      UserCredential cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      
      // Update Name
      await cred.user?.updateDisplayName(fullName);
      
      // Send Email Verification
      await cred.user?.sendEmailVerification();
      
      Get.snackbar(
        'Registration Successful', 
        'Please check your email to verify your account.', 
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade800,
      );
      
      Get.offAll(() => const LoginScreen());
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Registration Failed', e.message ?? 'An error occurred', backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
    } finally {
      isLoading.value = false;
    }
  }

  // 2. Login System
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      UserCredential cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
      
      // Force reload the user data to get the latest emailVerified status from Firebase servers
      if (cred.user != null) {
        await cred.user!.reload();
      }
      
      final currentUser = _auth.currentUser;

      // Check if email is verified
      if (currentUser != null && !currentUser.emailVerified) {
        Get.snackbar(
          'Email not verified', 
          'Please verify your email address before logging in.', 
          backgroundColor: Colors.orange.shade100,
          colorText: Colors.orange.shade900,
          duration: const Duration(seconds: 4),
          mainButton: TextButton(
            onPressed: () async {
              await currentUser.sendEmailVerification();
              Get.snackbar('Sent', 'A new verification email has been sent.', backgroundColor: Colors.green.shade100, colorText: Colors.green.shade900);
            },
            child: const Text('Resend Link'),
          ),
        );
        await _auth.signOut();
        return;
      }

      // Store user profile data locally for offline access
      await LocalProfileStore.saveProfile({
        'uid': currentUser?.uid,
        'name': currentUser?.displayName ?? 'Student',
        'email': currentUser?.email,
      });

      Get.offAll(() => const HomeShell());
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Login Failed', e.message ?? 'An error occurred', backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
    } finally {
      isLoading.value = false;
    }
  }

  // 3. Forgot Password / Reset
  Future<void> resetPassword(String email) async {
    if (email.trim().isEmpty) {
      Get.snackbar('Email Required', 'Please enter your email address to reset password.', backgroundColor: Colors.orange.shade100, colorText: Colors.orange.shade900);
      return;
    }
    try {
      isLoading.value = true;
      await _auth.sendPasswordResetEmail(email: email.trim());
      Get.snackbar(
        'Password Reset', 
        'A password reset link has been sent to $email', 
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
      );
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Error', e.message ?? 'Failed to send reset email', backgroundColor: Colors.red.shade100, colorText: Colors.red.shade900);
    } finally {
      isLoading.value = false;
    }
  }

  // 4. Logout & Clear Local Session
  Future<void> logout() async {
    await _auth.signOut();
    await LocalProfileStore.clearProfile();
    Get.offAll(() => const LoginScreen());
  }
}