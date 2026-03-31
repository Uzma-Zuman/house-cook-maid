import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void showShareDialog(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Share Through",
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    letterSpacing: -0.17,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 24),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildSimpleIcon(FontAwesomeIcons.facebook, "Facebook", Colors.blue),
                const SizedBox(width: 20),
                _buildSimpleIcon(FontAwesomeIcons.whatsapp, "WhatsApp", Colors.green),
                const SizedBox(width: 20),
                _buildSimpleIcon(FontAwesomeIcons.twitter, "Twitter", Colors.lightBlue),
                const SizedBox(width: 20),
                _buildMoreOption(),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      );
    },
  );
}

// 🔹 Function for normal icons (Facebook, WhatsApp, Twitter) without a circle
Widget _buildSimpleIcon(IconData icon, String label, Color color) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      FaIcon(icon, size: 40, color: color), // ✅ Just the icon (No extra container)
      const SizedBox(height: 5),
      Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
Widget _buildMoreOption() {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black, width: 1), // ✅ Black border
        ),
        child: const Center(
          child: Icon(Icons.more_horiz, size: 20, color: Colors.black),
        ),
      ),
      const SizedBox(height: 5),
      const Text(
        "More",
        style: TextStyle(
          fontSize: 14,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
