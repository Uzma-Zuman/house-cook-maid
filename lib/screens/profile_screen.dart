import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:house_cook_maid/screens/personal%20details.dart';
import 'package:house_cook_maid/screens/subscription%20screen.dart';
import '../controller/profile.dart';
import 'Sharing.dart';
import 'about us.dart';
import 'account deletion.dart';
import 'bookinghistory.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController profileController = Get.put(ProfileController());

  const ProfileScreen({super.key});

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
            top: 133,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Jenny Wilson",
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Image.asset('assets/verified.png', width: 18),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset('assets/star.png', width: 18),
                          const SizedBox(width: 4),
                          const Text("4.9 (123)", style: TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    ProfileOption(
                      icon: 'assets/subscriptions.png',
                      text: "Manage Subscription",
                      onTap: () => Get.to(() => SubscriptionScreen()),
                      isDarkBackground: true,
                    ),
                    ProfileOption(
                      icon: 'assets/history.png',
                      text: "Booking History",
                      onTap: () => Get.to(() => const BookingHistoryScreen()),
                    ),

                    const SectionHeader("Settings"),
                    ProfileOption(
                      icon: 'assets/Users.png',
                      text: "Personal Details",
                      onTap: () => Get.to(() => PersonalDetailsScreen()),
                    ),
                     const NotificationToggle(),
                    ProfileOption(
                      icon: 'assets/delete.png',
                      text: "Account Deletion",
                      onTap: () => Get.to(() => AccountDeletionScreen()),
                      isWarning: true,
                      noArrow: true,
                    ),

                    const SectionHeader("Support"),
                    ProfileOption(
                      icon: 'assets/info.png',
                      text: "About Us",
                      onTap: () => Get.to(() => AboutUsScreen()),
                    ),
                    ProfileOption(
                      icon: 'assets/support.png',
                      text: "Contact Support",
                      onTap: () => Get.to(() => AboutUsScreen()),
                    ),
                    ProfileOption(
                      icon: 'assets/privacy.png',
                      text: "Privacy Policy",
                      onTap: () => Get.to(() => AboutUsScreen()),
                    ),
                    ProfileOption(
                      icon: 'assets/terms.png',
                      text: "Terms & Conditions",
                      onTap: () => Get.to(() => AboutUsScreen()),
                    ),

                    const SectionHeader("Others"),
                    ProfileOption(
                      icon: 'assets/share.png',
                      text: "Share",
                      noArrow: true,
                      onTap: () {
                        showShareDialog(context);
                      },
                    ),
                    ProfileOption(
                      icon: 'assets/logout.png',
                      text: "Log Out",
                      noArrow: true,
                      onTap: profileController.logout,
                    ),
                    const SizedBox(height: 90),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 70,
            left: MediaQuery.of(context).size.width / 2 - 50,
            child: const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/profile photo.png'),
            ),
          ),
        ],
      ),
    );
  }
}


class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }
}

class ProfileOption extends StatelessWidget {
  final String icon;
  final String text;
  final bool isWarning;
  final bool noArrow;
  final bool isDarkBackground;
  final VoidCallback? onTap;

  const ProfileOption({
    super.key,
    required this.icon,
    required this.text,
    this.isWarning = false,
    this.noArrow = false,
    this.isDarkBackground = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          color: isWarning
              ? const Color(0xFFFFD6D6)
              : isDarkBackground
              ? const Color(0xFF301820)
              : const Color(0xFFF7F7F7),
          borderRadius: BorderRadius.circular(13.66),
          border: Border.all(
            color: const Color(0x10000000),
            width: 0.76,
          ),
        ),
        child: Row(
          children: [
            const SizedBox(width: 8),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isWarning ? const Color(0xFFD00000) : const Color(0xFF301820),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Center(
                child: Image.asset(icon, width: 16),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  color: isWarning
                      ? const Color(0xFFD00000)
                      : (isDarkBackground ? Colors.white : Colors.black),
                ),
              ),
            ),
            if (!noArrow)
              const Icon(Icons.arrow_forward_ios, size: 17, color: Colors.black),
          ],
        ),
      ),
    );
  }
}

// 🔹 Push Notification Toggle
class NotificationToggle extends StatefulWidget {
  const NotificationToggle({super.key});

  @override
  _NotificationToggleState createState() => _NotificationToggleState();
}

class _NotificationToggleState extends State<NotificationToggle> {
  bool isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(13.66),
        border: Border.all(
          color: const Color(0x10000000),
          width: 0.76,
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 8),
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: const Color(0xFF301820),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Center(child: Image.asset('assets/notifications.png', width: 16)),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              "Push Notifications",
              style: TextStyle(fontSize: 14, fontFamily: 'Inter', fontWeight: FontWeight.w500),
            ),
          ),
          Switch(
            value: isSwitched,
            onChanged: (value) {
              setState(() {
                isSwitched = value;
              });
            },
            activeThumbColor: Colors.white,
            activeTrackColor: const Color(0xFF301820),
            inactiveTrackColor: const Color(0xFF301820),
            inactiveThumbColor: Colors.white,
          ),
        ],
      ),

    );

  }
}