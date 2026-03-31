import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var fullNameController = TextEditingController().obs;
  var locationController = TextEditingController().obs;
  var zipCodeController = TextEditingController().obs;
  var emailController = TextEditingController().obs;
  var userId = "".obs;
  var profileImage = "assets/profil-photo.png".obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserDetails();
  }

  Future<void> fetchUserDetails() async {
    User? user = _auth.currentUser;
    if (user != null) {
      emailController.value.text = user.email ?? "No Email Found";
      userId.value = user.uid;

      DocumentSnapshot userDoc =
      await _firestore.collection("users").doc(user.uid).get();

      if (userDoc.exists) {
        Map<String, dynamic>? data = userDoc.data() as Map<String, dynamic>?;
        if (data != null) {
          fullNameController.value.text = data["name"] ?? "Unknown User";
          locationController.value.text = data["location"] ?? "No Location Found";
          zipCodeController.value.text = data["zipCode"] ?? "00000";
          profileImage.value = data["profileImage"] ?? "assets/profil-photo.png";
        }
      }
    }
  }

  Future<void> updateProfile() async {
    if (userId.isEmpty) return;

    try {
      await _firestore.collection("users").doc(userId.value).set({
        "name": fullNameController.value.text.trim(),
        "location": locationController.value.text.trim(),
        "zipCode": zipCodeController.value.text.trim(),
      }, SetOptions(merge: true));

      fetchUserDetails();
      Get.snackbar("Success", "Profile updated successfully!");
      Get.back();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
