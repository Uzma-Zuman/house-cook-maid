import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:house_cook_maid/screens/profile_screen.dart';
import 'package:house_cook_maid/screens/inbox.dart';
import 'package:house_cook_maid/screens/notifications.dart';
import '../controller/cook_controller.dart';
import '../controller/housecookmaid.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/cookcard.dart';
import '../widgets/filter_button.dart';

class HouseCookMaidScreen extends StatelessWidget {
  final HouseCookMaidController controller = Get.put(HouseCookMaidController());

  const HouseCookMaidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() => IndexedStack(
            index: controller.currentIndex.value,
            children: const [
              HomeScreen(),
              NotificationScreen(),
              InboxScreen(),
              ProfileScreen(),
            ],
          )),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: controller.currentIndex.value,
        onItemTapped: controller.changeIndex,
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final CookController cookController = Get.put(CookController());

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 60),
        _buildHeader(),
        const SizedBox(height: 20),
        _buildFilterButtons(),
        const SizedBox(height: 20),
        Expanded(
          child: Obx(() {
            if (cookController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            if (cookController.cooks.isEmpty) {
              return const Center(child: Text("No cooks available"));
            }

            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              itemCount: cookController.cooks.length,
              itemBuilder: (context, index) {
                return CookCard(
                    cook: cookController.cooks[index], showReviews: true);
              },
            );
          }),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("House\nCook Maid",
                      style: TextStyle(
                          fontSize: 26.32, fontWeight: FontWeight.w600)),
                  SizedBox(height: 2),
                  Text("Treat yourself to a chef-made meal!",
                      style: TextStyle(fontSize: 11.39, color: Colors.black54)),
                ],
              ),
            ],
          ),
          Positioned(
            top: 7,
            left: 251,
            child: GestureDetector(
              onTap: () {
                Get.to(() => const ProfileScreen());
              },
              child: Container(
                width: 69,
                height: 62,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    image: AssetImage("assets/profile.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButtons() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            FilterButton(label: "All", isSelected: true, width: 50, height: 50),
            SizedBox(width: 6),
            FilterButton(label: "Vegetarian", width: 120, height: 50),
            SizedBox(width: 6),
            FilterButton(label: "Non vegetarian", width: 150, height: 50),
          ],
        ),
      ),
    );
  }
}
