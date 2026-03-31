import 'package:flutter/material.dart';

class FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final double width;
  final double height;

  const FilterButton({super.key, 
    required this.label,
    this.isSelected = false,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0x1F000000), // 1px solid #0000000F
          width: 1,
        ),
        borderRadius: BorderRadius.circular(8),
        color: isSelected ? const Color(0xFF301820) : Colors.transparent, // Selected color #301820
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w500,
          fontSize: 17,
          height: 21.78 / 18,
          letterSpacing: 0,
          color: isSelected ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}
