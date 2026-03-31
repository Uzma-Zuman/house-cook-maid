import 'package:flutter/material.dart';
import '../models/cook_model.dart';
import '../services/firebase services.dart';
import '../widgets/cookcard.dart';
import 'esther howard.dart';


class BookingHistoryScreen extends StatelessWidget {
  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FirestoreService firestoreService = FirestoreService();

    return Scaffold(
      backgroundColor: const Color(0xFFECDAC6),
      body: Stack(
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
              width: 375,
              height: 714,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: StreamBuilder<List<Cook>>(
                  stream: firestoreService.getbookingHistory(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(child: Text("No booking history available"));
                    }

                    List<Cook> cooks = snapshot.data!;
                    return ListView.builder(
                      itemCount: cooks.length,
                      itemBuilder: (context, index) {
                        return CookCard(
                          cook: cooks[index],
                          isBookingHistory: true,
                          onRateNow: () {
                            if (cooks[index].isActive) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const EstherHowardScreen(),
                                ),
                              );
                            }
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
