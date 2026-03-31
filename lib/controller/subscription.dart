import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionController extends GetxController {
  var isPremium = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkSubscriptionStatus();
  }

  Future<void> _checkSubscriptionStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isPremium.value = prefs.getBool('isPremium') ?? false;
  }

  Future<void> buyPremium() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isPremium', true);
    isPremium.value = true;

    Get.snackbar("Success", "You are now a Premium user!");
    Get.back(result: true); // Close screen after purchase
  }
}
