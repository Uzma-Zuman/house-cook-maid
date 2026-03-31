import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../screens/login_screen.dart';

class ProfileController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void logout() async {
    await _auth.signOut();
    Get.offAll(() => LoginScreen()); // Navigate to login screen after logout
  }
}
