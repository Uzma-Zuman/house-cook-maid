import 'package:flutter/material.dart';
import 'package:house_cook_maid/screens/subscription%20screen.dart';

class CookDetailScreen extends StatefulWidget {
  final String name;
  final String service;
  final String image;
  final int age;
  final String location;
  final String zipCode;
  final double rating;
  final int reviews;

  const CookDetailScreen({
    super.key,
    required this.name,
    required this.service,
    required this.image,
    required this.age,
    required this.location,
    required this.zipCode,
    required this.rating,
    required this.reviews,
  });

  @override
  _CookDetailScreenState createState() => _CookDetailScreenState();
}

class _CookDetailScreenState extends State<CookDetailScreen> {
  bool isPremiumUser = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 474,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Spacer(),
                const Text(
                  "Cook Details",
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    height: 24.2 / 20,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, size: 28),
                  onPressed: () => Navigator.pop(context, isPremiumUser),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(97.78),
                  child: Image.asset(
                    widget.image,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.name,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        height: 19.36 / 16,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.service,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        height: 14.52 / 12,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0x14301820),
                  ),
                  child: IconButton(
                    icon: Image.asset(
                      "assets/message.png",
                      width: 29.81,
                      height: 29.81,
                    ),
                    onPressed: () {},
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Align(alignment: Alignment.centerLeft, child: _infoRow("Age", "${widget.age}")),
            Align(alignment: Alignment.centerLeft, child: _infoRow("Location", widget.location)),
            Align(alignment: Alignment.centerLeft, child: _infoRow("Zip Code", widget.zipCode)),
            Align(alignment: Alignment.centerLeft, child: _infoRow("Rating", "⭐ ${widget.rating} (${widget.reviews})")),

            const Spacer(),

            GestureDetector(
              onTap: () async {
                if (!isPremiumUser) {
                  bool? result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  SubscriptionScreen()),
                  );

                  if (result == true) {
                    setState(() {
                      isPremiumUser = true;
                    });
                  }
                }
              },
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF301820),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/call.png", width: 24, height: 24, errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.call, color: Colors.white);
                    }),
                    const SizedBox(width: 10),
                    Text(
                      isPremiumUser ? "+91-965-557-9927" : "For Premium Users",
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

// Show cook detail screen
void showCookDetailSheet(BuildContext context, Map<String, dynamic> cook) async {
  bool? result = await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return CookDetailScreen(
        name: cook["name"] ?? "",
        service: cook["service"] ?? "",
        image: cook["image"] ?? "assets/default.png",
        age: cook["age"] ?? 0,
        location: cook["location"] ?? "",
        zipCode: cook["zipCode"] ?? "",
        rating: cook["rating"] ?? 0.0,
        reviews: cook["reviews"] ?? 0,
      );
    },
  );

  if (result == true) {
  }
}
