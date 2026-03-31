import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth controller.dart';
import 'sign_up_screen.dart';
import 'forget password.dart';

class LoginScreen extends StatelessWidget {
  final AuthController authController = Get.put(AuthController());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Container(
            color: const Color(0xFFECDAC6),
            height: MediaQuery.of(context).size.height * 0.4,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset('assets/login vector.png', fit: BoxFit.cover),
                ),
                Align(
                  alignment: Alignment.center,
                  child: Image.asset('assets/logo_login.png', width: 134, height: 178, fit: BoxFit.contain),
                ),
              ],
            ),
          ),

          // Bottom white container with login form
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.65,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(  // <-- FIX: Wrap with SingleChildScrollView
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                      const Text(
                        'Welcome Sign in',
                        style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Login to continue using our platform',
                        style: TextStyle(fontSize: 14, color: Colors.black54, fontFamily: 'Poppins'),
                      ),
                      const SizedBox(height: 25),

                      // Email Field
                      const Text('Email', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black54)),
                      const SizedBox(height: 5),
                      TextField(
                        controller: emailController,
                        decoration: const InputDecoration(
                          hintText: 'jaannecooper@gmail.com',
                          enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black26)),
                          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF5C2C06))),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Password Field
                      const Text('Password', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black54)),
                      const SizedBox(height: 5),
                      Obx(() => TextField(
                        controller: passwordController,
                        obscureText: !authController.isPasswordVisible.value,
                        decoration: InputDecoration(
                          hintText: 'Enter your password',
                          suffixIcon: GestureDetector(
                            onTap: () => authController.isPasswordVisible.toggle(),
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: Image.asset(
                                authController.isPasswordVisible.value ? 'assets/eye.png' : 'assets/hidden-eye.png',
                                width: 20,
                              ),
                            ),
                          ),
                          enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.black26)),
                          focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF5C2C06))),
                        ),
                      )),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => Get.to(() => ForgotPasswordScreen()),
                          child: const Text('Forgot Password?', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF301820))),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Login Button
                      Obx(() => SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: authController.isLoading.value
                              ? null
                              : () => authController.signIn(emailController.text, passwordController.text),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF301820),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: authController.isLoading.value
                              ? const CircularProgressIndicator(color: Colors.white)
                              : const Text('Login', style: TextStyle(fontSize: 14, color: Colors.white)),
                        ),
                      )),

                      const SizedBox(height: 8),


                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            side: const BorderSide(color: Color(0xFF5C2C06)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: const Text('Login as service provider?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Color(0x90301820))),
                        ),
                      ),

                      const SizedBox(height: 5),

                      // Signup Navigation
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don’t have an Account?", style: TextStyle(fontSize: 14, color: Color(0xFF777E90))),
                          TextButton(
                            onPressed: () => Get.to(() => SignUpScreen()),
                            child: const Text('Sign Up', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF5C2C06))),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),  // <-- FIX: Extra spacing at bottom
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
