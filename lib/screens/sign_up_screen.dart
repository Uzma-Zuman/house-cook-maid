import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth controller.dart';
import '../widgets/custom-text-field.dart';
import '../widgets/phone number.dart';

class SignUpScreen extends StatelessWidget {
  final AuthController authController = Get.put(AuthController());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();

  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECDAC6),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 250,
              child: Image.asset('assets/Vector 5.png', fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 59,
            left: 16,
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Image.asset("assets/arrow.png", width: 25, height: 25.38),
            ),
          ),
          const Positioned(
            top: 43,
            left: 145.15,
            child: Text(
              "Sign Up",
              style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700, fontSize: 21.86, color: Colors.black),
              textAlign: TextAlign.center,
            ),
          ),
          const Positioned(
            top: 75.79,
            left: 65,
            child: Text(
              "Enter your credentials to continue",
              style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400, fontSize: 14.57, color: Color(0x66000000)),
              textAlign: TextAlign.center,
            ),
          ),
          Positioned(
            top: 172,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 80),
                    const TextFieldLabel("Full Name"),
                    CustomTextField(controller: fullNameController, hintText: "Janne Cooper"),
                    const SizedBox(height: 12),
                    const TextFieldLabel("Email"),
                    CustomTextField(controller: emailController, hintText: "jannecooper@gmail.com"),
                    const SizedBox(height: 12),
                    const PhoneNumberField(),
                    const SizedBox(height: 12),
                    const TextFieldLabel("Password"),
                    CustomTextField(
                      hintImage: "assets/pwrd.png",
                      obscureText: true,
                      isPassword: true,
                      controller: passwordController,
                    ),
                    const SizedBox(height: 12),
                    const TextFieldLabel("Confirm Password"),
                    CustomTextField(
                      hintImage: "assets/pwrd.png",
                      obscureText: true,
                      isPassword: true,
                      controller: confirmPasswordController,
                    ),
                    const SizedBox(height: 12),
                    const TextFieldLabel("Location"),
                    const CustomTextField(hintText: "2464 Royal Ln. Mesa, New Jersey 45463", isLocation: true),
                    const SizedBox(height: 12),
                    const TextFieldLabel("Zip Code"),
                    const CustomTextField(hintText: "54624"),
                    const SizedBox(height: 24),
                    Obx(() => SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: authController.isLoading.value
                            ? null
                            : () => authController.signUp(
                          emailController.text,
                          passwordController.text,
                          confirmPasswordController.text,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF301820),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        child: authController.isLoading.value
                            ? const SizedBox(
                            height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            : const Text('Sign Up', style: TextStyle(fontSize: 14, color: Colors.white)),
                      ),
                    )),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          side: const BorderSide(color: Color(0xFF5C2C06)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        child: const Text(
                          'Login as service provider?',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Color(0x90301820)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Already have an Account? ",
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Color(0xFF777E90)),
                        ),
                        TextButton(
                          onPressed: () => Get.toNamed('/login'),
                          child: const Text('Login', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF5C2C06))),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 115,
            left: MediaQuery.of(context).size.width / 2 - 60,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Image.asset('assets/placeholder.png', width: 120, height: 120, fit: BoxFit.contain),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
