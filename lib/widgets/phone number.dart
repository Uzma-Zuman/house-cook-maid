import 'dart:ui';

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

import '../screens/sign_up_screen.dart';
import 'custom-text-field.dart';

class PhoneNumberField extends StatefulWidget {
  final TextEditingController? controller;

  const PhoneNumberField({super.key, this.controller});

  @override
  _PhoneNumberFieldState createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  String selectedCountryCode = "+1"; // Default country code
  String selectedCountryFlag = "🇺🇸"; // Default flag

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TextFieldLabel("Phone Number"),
        const SizedBox(height: 6),
        Row(
          children: [
            GestureDetector(
              onTap: () {
                showCountryPicker(
                  context: context,
                  showPhoneCode: true,
                  onSelect: (Country country) {
                    setState(() {
                      selectedCountryCode = "+${country.phoneCode}";
                      selectedCountryFlag = country.flagEmoji;
                    });
                  },
                );
              },
              child: Row(
                children: [
                  Text(selectedCountryFlag, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 6),
                  Text(selectedCountryCode, style: const TextStyle(fontSize: 14, fontFamily: 'Poppins', fontWeight: FontWeight.w500, color: Color(0xFF23262F))),
                  const Icon(Icons.arrow_drop_down, color: Colors.black),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(width: 1, height: 28, color: Colors.grey), // Separator inside row
            const SizedBox(width: 10),
            const Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: "85487 47853",
                  border: InputBorder.none,
                ),
                style: TextStyle(fontSize: 14, fontFamily: 'Poppins', fontWeight: FontWeight.w500, color: Color(0xFF23262F)),
                keyboardType: TextInputType.phone,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 1,
          color: Colors.grey.shade400,
        ),
      ],
    );
  }
}