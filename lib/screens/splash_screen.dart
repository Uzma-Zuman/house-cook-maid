import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/splash.dart';

class SplashScreen extends StatelessWidget {
  final SplashController controller = Get.put(SplashController());

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller.pageController,
        onPageChanged: (index) {
          controller.currentPage.value = index; // ✅ Reactive Variable
        },
        children: [
          const SplashScreenPage(
            backgroundColor: Colors.white,
            logoPath: 'assets/logo2.png',
            textColor: Colors.black,
          ),
          const SplashScreenPage(
            backgroundColor: Color(0xFFF5E4DA),
            logoPath: 'assets/logo1.png',
            textColor: Colors.black,
          ),
          FinalSplashScreen(),
        ],
      ),
    );
  }
}

class SplashScreenPage extends StatelessWidget {
  final Color backgroundColor;
  final String logoPath;
  final Color textColor;

  const SplashScreenPage({
    super.key,
    required this.backgroundColor,
    required this.logoPath,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/Vector 4.png',
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(logoPath, height: 150), // Logo
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FinalSplashScreen extends StatelessWidget {
  final SplashController controller = Get.find<SplashController>();

  const FinalSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double maxDrag = screenWidth - 100;
    double dragThreshold = maxDrag - 20;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/splash_background.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.4)),

          Positioned(
            top: 78,
            left: 16,
            child: Image.asset('assets/logo_splash.png', height: 50),
          ),

          const Positioned(
            top: 434,
            left: 16,
            child: SizedBox(
              width: 343,
              child: Text(
                "Expert Meal Preparation and Kitchen Care!!!",
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 40,
                  fontWeight: FontWeight.w600,
                  height: 48 / 40,
                  letterSpacing: -0.02,
                  color: Colors.white,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),

          Positioned(
            top: 583,
            left: 16,
            right: 16,
            child: SizedBox(
              width: 343,
              child: Text(
                "A House Food Maid prepares meals, manages kitchen cleanliness, "
                    "and ensures efficient meal planning and organization in the household.",
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  height: 24.29 / 16,
                  letterSpacing: 0.05,
                  color: Colors.white.withOpacity(0.7),
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),

          Positioned(
            top: 690,
            left: 16,
            right: 16,
            child: Container(
              width: double.infinity,
              height: 74,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // "Get Started" Text
                  const Text(
                    "Get Started",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),


                  Obx(() => Positioned(
                    left: controller.playButtonPosition.value,
                    top: 11,
                    child: GestureDetector(
                      onHorizontalDragUpdate: (details) {
                        double newPosition = controller.playButtonPosition.value + details.delta.dx;

                        if (newPosition >= 8 && newPosition <= maxDrag) {
                          controller.playButtonPosition.value = newPosition;
                        }
                      },
                      onHorizontalDragEnd: (details) {
                        if (controller.playButtonPosition.value >= dragThreshold) {
                          print("✅ Play button dragged to end, navigating...");
                          Future.delayed(const Duration(milliseconds: 300), () {
                            controller.goToLogin();
                          });
                        } else {
                          print("🔄 Resetting Play button position.");
                          controller.playButtonPosition.value = 8; // Reset
                        }
                      },
                      child: Image.asset(
                        "assets/play icon.png",
                        width: 65,
                        height: 65,
                      ),
                    ),
                  )),

                  // Arrows (Disappear when fully dragged)
                  Obx(() => controller.playButtonPosition.value < dragThreshold
                      ? Positioned(
                    right: 16,
                    top: 31,
                    child: Image.asset(
                      "assets/arrows.png",
                      width: 22,
                      height: 12,
                    ),
                  )
                      : const SizedBox.shrink()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
