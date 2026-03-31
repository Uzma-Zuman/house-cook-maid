import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  var isLoading = false.obs;
  var isPasswordVisible = false.obs;

  Future<void> signIn(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Email and password cannot be empty');
      return;
    }

    isLoading.value = true;
    try {
      await _auth.signInWithEmailAndPassword(email: email.trim(), password: password.trim());
      Get.offAllNamed('/home'); // Navigate after login
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Email or Password is incorrect. Please try again.';
      if (e.code == 'user-not-found') {
        errorMessage = 'No user found with this email.';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Incorrect password. Please try again.';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'Invalid email format.';
      }
      Get.snackbar('Login Error', errorMessage);
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> signUp(String email, String password, String confirmPassword) async {
    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      Get.snackbar('Error', 'All fields are required');
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    isLoading.value = true;
    try {
      await _auth.createUserWithEmailAndPassword(email: email.trim(), password: password.trim());
      Get.snackbar('Success', 'Account created successfully!');
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar('Signup Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

}
