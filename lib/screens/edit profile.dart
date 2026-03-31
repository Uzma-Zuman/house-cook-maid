import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../controller/user.dart';
import '../widgets/custom-text-field.dart';

class EditProfileScreen extends StatelessWidget {
  final UserController userController = Get.put(UserController());

  EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECDAC6),
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                Positioned.fill(
                  child: Image.asset("assets/Vector 5.png", fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Image.asset(
                          "assets/arrow.png",
                          width: 25,
                          height: 25.38,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        "Edit Profile",
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: [
                          Obx(() => ClipRRect(
                            borderRadius: BorderRadius.circular(60),
                            child: Image.network(
                              userController.profileImage.value,
                              width: 120,
                              height: 120,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  'assets/profil-photo.png',
                                  width: 120,
                                  height: 120,
                                );
                              },
                            ),
                          )),
                          Positioned(
                            bottom: -12,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Image.asset(
                                'assets/camera.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: TextFieldLabel("Full Name"),
                      ),
                      Obx(() => CustomTextField(controller: userController.fullNameController.value)),

                      const SizedBox(height: 16),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: TextFieldLabel("Location"),
                      ),
                      Obx(() => CustomTextField(controller: userController.locationController.value, isLocation: true)),

                      const SizedBox(height: 16),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: TextFieldLabel("Zip Code"),
                      ),
                      Obx(() => CustomTextField(controller: userController.zipCodeController.value)),

                      const SizedBox(height: 16),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: TextFieldLabel("Email"),
                      ),
                      Obx(() => CustomTextField(controller: userController.emailController.value, readOnly: true)),

                      const SizedBox(height: 30),
                      SizedBox(
                        width: 339,
                        height: 60,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF301820),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          onPressed: userController.updateProfile,
                          child: const Text(
                            "Save",
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}