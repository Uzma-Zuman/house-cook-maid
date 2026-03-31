import 'package:flutter/material.dart';

class AccountDeletionScreen extends StatelessWidget {
  const AccountDeletionScreen({super.key});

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
            top: 60,
            left: 16,
            right: 16,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Image.asset(
                    "assets/arrow.png",
                    width: 25,
                    height: 25.38,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  "Account Deletion",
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

          /// **Main Content Container (EXACT SIZE: width: 375, height: 714, top: 107)**
          Positioned(
            top: 107,
            left: 0,
            right: 0,
            child: Container(
              width: 375, // Fixed width
              height: 714, // Fixed height
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        "assets/delete icon.png",
                        width: 30,
                        height: 30,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          "Your account will be permanently deleted.\nYou no longer can access it.",
                          style: TextStyle(
                            fontFamily: "Inter",
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: Color(0xFFCF0A0A),
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),


                  const Text(
                    "Enter your password",
                    style: TextStyle(
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 12),


                  Container(
                    width: 343,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F7F7),
                      borderRadius: BorderRadius.circular(13.66),
                      border: Border.all(color: const Color(0x0F000000), width: 0.76),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 16),

                        /// **Custom Dots Instead of Text**
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: List.generate(
                              10, // Number of dots
                                  (index) => Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: Image.asset(
                                  "assets/dot.png",
                                  width: 8,
                                  height: 8,
                                ),
                              ),
                            ),
                          ),
                        ),


                        Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: Image.asset(
                            "assets/eye.png",
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 160),


                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF301820),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () {
                        // TODO: Add delete account logic
                      },
                      child: const Text(
                        "Delete Account",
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
        ],
      ),
    );
  }
}
