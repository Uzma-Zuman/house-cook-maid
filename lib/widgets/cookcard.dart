import 'package:flutter/material.dart';
import '../models/cook_model.dart';
import '../screens/cookdetailscreen.dart';

class CookCard extends StatelessWidget {
  final Cook cook;
  final bool isBookingHistory;
  final VoidCallback? onRateNow;
  final bool showReviews; // New flag



  const CookCard({
    super.key,
    required this.cook,this.showReviews = false,
    this.isBookingHistory = false,
    this.onRateNow,
  });

  @override
  Widget build(BuildContext context) {
    bool isInactive = isBookingHistory && cook.rating == 0;
    bool hideRatingForSpecificCooks =
        isBookingHistory && (cook.name == "Anjali Gupta" || cook.name == "Harpreet Singh");

    bool isSpecificCook = cook.name == "Anjali Gupta" || cook.name == "Harpreet Singh";
    print("🔍 Checking Image Path: ${cook.image}");

    return Container(
      width: 339,
      height: 120,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(13.66),
        border: Border.all(width: 0.76, color: const Color(0x0F000000)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14.56),
              child: Image.asset(
                cook.image,
                width: 114,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 22),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          print("CookCard tapped: ${cook.name}"); // Debugging
                          showCookDetailSheet(context, {
                            "name": cook.name,
                            "service": cook.service,
                            "image": cook.image,
                            "age": cook.age ?? 24, // Default age
                            "location": cook.location ?? "No Address Provided",
                            "zipCode": cook.zipCode ?? "000000",
                            "rating": cook.rating,
                            "reviews": cook.reviews,
                          });
                        },
                        child: Text(
                          cook.name,
                          style: const TextStyle(
                            fontFamily: 'Public Sans',
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            height: 16.45 / 14,
                            color: Colors.black, // No underline
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ),
                    if (!isBookingHistory)
                      Row(
                        children: [
                          Image.asset(
                            'assets/star.png',
                            width: 14,
                            height: 14,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            cook.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          if (showReviews)
                            Padding(
                              padding: const EdgeInsets.only(left: 4.0),
                              child: Text(
                                "(${cook.reviews})",
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(
                        text: "Service: ",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0x80000000),
                        ),
                      ),
                      TextSpan(
                        text: cook.service,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF000000),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (isBookingHistory)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (cook.rating > 0 && !hideRatingForSpecificCooks)
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/star.png',
                                width: 14,
                                height: 14,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                cook.rating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              if (showReviews)
                                Padding(
                                  padding: const EdgeInsets.only(left: 4.0),
                                  child: Text(
                                    "(${cook.reviews})",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        )
                      else
                        const SizedBox(width: 40), // Keeps alignment for "Rate Now" button

                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF301820),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                            minimumSize: const Size(86, 30),
                          ).copyWith(
                            backgroundColor: WidgetStateProperty.all(
                              isInactive
                                  ? const Color(0xFF301820).withOpacity(0.2) // Higher opacity for inactive button
                                  : isSpecificCook
                                  ? const Color(0xFF301820).withOpacity(0.5) // 0.5 opacity for specific cooks
                                  : const Color(0xFF301820), // Full opacity for others
                            ),
                          ),
                          onPressed: onRateNow,

                          child: const Text(
                            "Rate Now",
                            style: TextStyle(fontSize: 12, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF301820),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7),
                          ),
                          minimumSize: const Size(86, 30),
                        ),
                        onPressed: () {
                          // TODO: Handle messaging logic
                        },
                        child: const Text(
                          "Message",
                          style: TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 2),
              ],
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }
}