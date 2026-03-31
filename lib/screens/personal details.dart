import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/user.dart';
import '../widgets/custom-text-field.dart';
import 'edit profile.dart';


class PersonalDetailsScreen extends StatelessWidget {
  final UserController userController = Get.put(UserController());

  PersonalDetailsScreen({super.key});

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
            child: Image.asset(
              "assets/Vector 5.png",
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 65,
            left: 16,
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
                const SizedBox(width: 4),
                const Text(
                  "Personal Details",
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
          Positioned(
            top: 107,
            left: 0,
            right: 0,
            child: Container(
              width: 375,
              height: 714,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => Container(
                      width: 339,
                      height: 132,
                      decoration: BoxDecoration(
                        color: const Color(0xFF301820),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 13,
                            left: 14,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(70),
                              child: Image.network(
                                userController.profileImage.value,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    'assets/profile photo.png',
                                    width: 60,
                                    height: 60,
                                  );
                                },
                              ),
                            ),
                          ),
                          Positioned(
                            top: 84,
                            left: 14,
                            child: Text(
                              userController.fullNameController.value.text,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 88,
                            left: 291,
                            child: GestureDetector(
                              onTap: () {
                                Get.to(() => EditProfileScreen())!
                                    .then((_) => userController.fetchUserDetails());
                              },
                              child: Image.asset(
                                'assets/edit.png',
                                width: 24,
                                height: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
                    const SizedBox(height: 30),
                    const TextFieldLabel("Email"),
                    Obx(() => CustomTextField(
                      controller: userController.emailController.value,
                      readOnly: true,
                    )),
                    const SizedBox(height: 16),
                    const TextFieldLabel("Location"),
                    Obx(() => CustomTextField(
                      controller: userController.locationController.value,
                      isLocation: true,
                    )),
                    const SizedBox(height: 16),
                    const TextFieldLabel("Zip Code"),
                    Obx(() => CustomTextField(
                      controller: userController.zipCodeController.value,
                    )),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
