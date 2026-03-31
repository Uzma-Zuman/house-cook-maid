import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/subscription.dart';


class SubscriptionScreen extends StatelessWidget {
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());

  const SubscriptionScreen({super.key});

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
                  child: Image.asset("assets/arrow.png", width: 25, height: 25.38),
                ),
                const SizedBox(width: 10),
                const Text(
                  "Subscription",
                  style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: 18),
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
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Image.asset("assets/subscription.png", width: 104, height: 104),
                  const SizedBox(height: 1),
                  const Text("Subscription", style: TextStyle(fontFamily: 'Inter', fontSize: 12)),
                  const SizedBox(height: 1),
                  const Text("Go Premium", style: TextStyle(fontFamily: 'Inter', fontSize: 20, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  Image.asset("assets/line.png", width: 311, height: 3),
                  const SizedBox(height: 30),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text("Get full access to all features", style: TextStyle(fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: 343,
                    height: 96,
                    decoration: BoxDecoration(color: const Color(0xFFECDAC6), borderRadius: BorderRadius.circular(18)),
                    alignment: Alignment.center,
                    child: const Text("₹ 50.00 Only", style: TextStyle(fontFamily: 'Inter', fontSize: 24, fontWeight: FontWeight.w500)),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 90),
                    child: Obx(() {
                      return GestureDetector(
                        onTap: subscriptionController.isPremium.value ? null : subscriptionController.buyPremium,
                        child: Container(
                          width: 343,
                          height: 60,
                          decoration: BoxDecoration(
                            color: subscriptionController.isPremium.value ? Colors.grey : const Color(0xFF301820),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            subscriptionController.isPremium.value ? "You are Premium" : "Go Premium",
                            style: const TextStyle(fontFamily: 'Inter', fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
