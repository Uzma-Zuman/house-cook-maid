import 'package:flutter/material.dart';

class RatingDialog extends StatefulWidget {
  final String chefName;
  final String chefRole;
  final String chefImage;

  const RatingDialog({
    super.key,
    required this.chefName,
    required this.chefRole,
    required this.chefImage,
  });

  @override
  State<RatingDialog> createState() => _RatingDialogState();
}

class _RatingDialogState extends State<RatingDialog> {
  int selectedStars = 0;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Close Button
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, size: 24),
              ),
            ),
            const SizedBox(height: 10),

            // Chef Image
            CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage(widget.chefImage),
            ),
            const SizedBox(height: 6),

            // Chef Name
            Text(
              widget.chefName,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 20,
                color: Colors.black,
              ),
            ),

            // Chef Role
            Text(
              widget.chefRole,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 10),

            // Star Rating Container
            Container(
              width: 220,
              height: 66,
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(13.66),
                border: Border.all(color: const Color(0x10000000), width: 0.76),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedStars = index + 1;
                      });
                    },
                    child: Container(
                      width: 33.333,
                      height: 33.333,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      child: Center(
                        child: Image.asset(
                          index < selectedStars
                              ? 'assets/star_fill.png'  // Highlighted star
                              : 'assets/star _outlined.png', // Outlined star
                          width: 28,
                          height: 28,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 24),

            // Leave a Review Button
            SizedBox(
              width: 339,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF301820),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                },
                child: const Text(
                  "Leave a Review",
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
