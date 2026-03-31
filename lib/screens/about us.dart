import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECDAC6), // Background from Figma
      body: Stack(
        children: [
          /// **Background Image**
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

          /// **Back Button & Title**
          Positioned(
            top: 60, // Consistent with other screens
            left: 16,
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
                  "About Us",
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

          /// **Main Content Container**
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// **Title 1**
                    const Text(
                      "Lorem ipsum",
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        height: 1.25,
                        letterSpacing: -0.01,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 2),


                    Text(
                      "dolor sit amet consectetur. Quam bibendum sit nec egestas facilisis molestie nisi sit sed. "
                          "Lobortis neque neque amet facilisis sapien velit sed id suspendisse. Sed ac porta pellentesque magna. "
                          "Varius nisl aliquet mauris tempor amet in. dolor sit amet consectetur. Quam bibendum sit nec egestas facilisis "
                          "molestie nisi sit sed. Lobortis neque neque amet facilisis sapien velit sed id suspendisse. Sed ac porta pellentesque "
                          "magna. Varius nisl aliquet mauris tempor amet in.",
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 20 / 14,
                        letterSpacing: -0.01,
                        color: Colors.black.withOpacity(0.6),
                        textBaseline: TextBaseline.alphabetic,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 2),

                    /// **Title 2**
                    const Text(
                      "Lorem ipsum",
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        height: 1.25,
                        letterSpacing: -0.01,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 2),


                    Text(
                      "dolor sit amet consectetur. Quam bibendum sit nec egestas facilisis molestie nisi sit sed. "
                          "Lobortis neque neque amet facilisis sapien velit sed id suspendisse. Sed ac porta pellentesque magna. "
                          "Varius nisl aliquet mauris tempor amet in. dolor sit amet consectetur. Quam bibendum sit nec egestas facilisis "
                          "molestie nisi sit sed. Lobortis neque neque amet facilisis sapien velit sed id suspendisse. Sed ac porta pellentesque "
                          "magna. Varius nisl aliquet mauris tempor amet in.",
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 20 / 14, // Line height conversion
                        letterSpacing: -0.01,
                        color: Colors.black.withOpacity(0.6),
                        textBaseline: TextBaseline.alphabetic,
                      ),
                      textAlign: TextAlign.justify,
                    ),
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
