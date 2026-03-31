import 'package:flutter/material.dart';

void showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Align(
        alignment: Alignment.center, // Ensures full width
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 310, // Exact Width
            height: 319, // Exact Height
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10), // Border Radius
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24), // Adjust padding
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Center vertically
              crossAxisAlignment: CrossAxisAlignment.center, // Align horizontally
              children: [
                // Logout Icon
                Image.asset(
                  'assets/logout-icon.png',
                  width: 72,
                  height: 72,
                  color: const Color(0xFF301820).withOpacity(0.6),
                ),
                const SizedBox(height: 16),

                // Title (Sign Out)
                const Text(
                  "Sign out",
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    fontSize: 22,
                    letterSpacing: 0.1,
                    height: 1.0,
                    color: Color(0xFF301820),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                // Description (with 50% opacity)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Are you sure to sign out your account?",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      letterSpacing: 0.002,
                      height: 1.0,
                      color: Colors.black.withOpacity(0.5),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),

                // Sign Out Button
                SizedBox(
                  width: 295,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF301820),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      // Add logout logic here
                    },
                    child: const Text(
                      "Sign Out",
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        letterSpacing: 0.002,
                        height: 1.0,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Cancel Button (with 50% opacity)
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Text(
                    "Cancel",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      letterSpacing: 0.002,
                      height: 1.0,
                      color: Colors.black.withOpacity(0.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
