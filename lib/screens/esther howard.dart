import 'package:flutter/material.dart';
import 'package:house_cook_maid/screens/rating%20dialog.dart';

import '../services/firebase services.dart';


class EstherHowardScreen extends StatefulWidget {
  const EstherHowardScreen({super.key});

  @override
  State<EstherHowardScreen> createState() => _EstherHowardScreenState();
}

class _EstherHowardScreenState extends State<EstherHowardScreen> {
  final FirestoreService firestoreService = FirestoreService();

  void showRatingDialog(BuildContext context, String chefName, String chefImage) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return RatingDialog(
          chefName: chefName,
          chefRole: "(Sauce Chef)",  // ✅ Only added here
          chefImage: chefImage,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECDAC6),
      body: StreamBuilder<Map<String, dynamic>?>(
        stream: firestoreService.getEstherHoward(),
        builder: (context, snapshot) {
          print("📡 Stream Triggered for Esther Howard");

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data == null) {
            print("⚠️ No data found for Esther Howard.");
            return const Center(child: Text("No data available for Esther Howard"));
          }

          var chefData = snapshot.data!;
          String chefName = chefData['name'] ?? "Esther Howard";
          String chefImage = chefData['image'] ?? "assets/default_profile.png";
          String chefDate = chefData['date'] ?? "12/07/2024";
          String chefDescription = chefData['description'] ?? "Description not available.";

          return Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(
                  'assets/Vector 5.png',
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 60,
                left: 16,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Image.asset(
                        'assets/arrow.png',
                        width: 25,
                        height: 25.38,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Booking History",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 107,
                left: 0,
                right: 0,
                child: Container(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height - 107,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        _buildCookCard(
                          name: chefName,
                          date: chefDate,
                          description: chefDescription,
                          image: chefImage,
                          buttonText: "Rate Now",
                          onTap: () => showRatingDialog(context, chefName, chefImage),
                        ),
                        const SizedBox(height: 16),
                        _buildCookCard(
                          name: chefName,
                          date: chefDate,
                          description: chefDescription,
                          image: chefImage,
                          buttonText: "Book Again",
                          onTap: () {
                            // Handle rebooking logic here
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCookCard({
    required String name,
    required String date,
    required String description,
    required String image,
    required String buttonText,
    required VoidCallback onTap,
  }) {
    return Container(
      width: 339,
      height: 120,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7), // Background color
        borderRadius: BorderRadius.circular(14.56),
        border: Border.all(
          color: const Color(0x0F000000), // Light black border
          width: 0.76,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            spreadRadius: 2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // Cook Image
            ClipRRect(
              borderRadius: BorderRadius.circular(14.56),
              child: Image.asset(
                image,
                width: 114,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            // Name, Date, Description & Button
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Cook Name
                      Text(
                        name,
                        style: const TextStyle(
                          fontFamily: 'Public Sans',
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                      // Date (aligned right)
                      Text(
                        date,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Description
                  Text(
                    description,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      height: 14.52 / 12,
                      letterSpacing: 0,
                      color: Colors.black54,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: 86,
                        height: 30,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF301820),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          onPressed: onTap,
                          child: Text(
                            buttonText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}