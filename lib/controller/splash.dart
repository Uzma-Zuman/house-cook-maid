import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../screens/login_screen.dart';

class SplashController extends GetxController {
  var currentPage = 0.obs;
  var playButtonPosition = 8.0.obs;
  PageController pageController = PageController();

  void nextPage() {
    if (currentPage.value < 2) {
      pageController.nextPage(
          duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    }
  }

  void goToLogin() {
    print("Navigating to Login Screen...");
    Future.delayed(const Duration(milliseconds: 300), () {
      if (Get.context != null) {
        Get.offAll(() => LoginScreen());
      } else {
        print(" Get.context is null. Navigation failed.");
      }
    });
  }
}
