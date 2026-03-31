import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class BottomNavBar extends StatelessWidget {
  final RxInt selectedIndex;
  final Function(int) onItemTapped;

  BottomNavBar({super.key, required int selectedIndex, required this.onItemTapped})
      : selectedIndex = selectedIndex.obs;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
    child: Obx(() => Container(
        width: 343,
        height: 74,
        decoration: BoxDecoration(
          color: const Color(0xFF301820), // Background color
          borderRadius: BorderRadius.circular(37), // Rounded corners
          border: Border.all(color: const Color(0xFF301820), width: 0.95),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(4, (index) {
            bool isSelected = selectedIndex == index;
            return GestureDetector(
            onTap: () {
            onItemTapped(index);
            selectedIndex.value = index; // Ensure reactive update
            },child: Container(
                width: 66.5,
                height: 66.5,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFECDAC6) // Light beige for active item
                      : const Color(0xFF4A2A32), // Light shadow of background
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset(
                    getIconPath(index),
                    width: 28,
                    height: 28,
                  ),
                ),
            ),
            );
          }),
        ),
    )),
    );
  }



  String getIconPath(int index) {
    switch (index) {
      case 0:
        return 'assets/home.png';
      case 1:
        return 'assets/notification.png';
      case 2:
        return 'assets/messages.png';
      case 3:
        return 'assets/user.png';
      default:
        return '';
    }
  }
}
