import 'package:flutter/material.dart';
import 'package:house_cook_maid/screens/profile_screen.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/chat tile.dart';

import 'chat screen.dart';
class InboxScreen extends StatelessWidget {
  final List<Map<String, dynamic>> chats = [
    {
      "name": "Robert Fox",
      "message": "Perfect! Will Check It.",
      "time": "10:23 pm",
      "image": "assets/Robert.png",
      "isFullMessage": false
    },
    {
      "name": "Jenny Wilson",
      "message": "Thanks, Jimmy! Talk Later",
      "time": "06:54 pm",
      "image": "assets/profile photo.png",
      "isFullMessage": false
    },
    {
      "name": "Floyd Miles",
      "message": "Done Sed Erat Ut Magna...",
      "time": "12:23 pm",
      "image": "assets/Floyd Miles.png",
      "isFullMessage": false
    },
    {
      "name": "Ronald Richards",
      "message": "Aliquam Porta Nisi Dolor...",
      "time": "12:23 pm",
      "image": "assets/Ronald Richards.png",
      "isFullMessage": false
    },
    {
      "name": "Jane Cooper",
      "message": "Okay. I'll Tell Him About It",
      "time": "12:23 pm",
      "image": "assets/Jane Cooper.png",
      "isFullMessage": false
    },
    {
      "name": "Courtney Henry",
      "message": "Good Nite, Honey!",
      "time": "12:23 pm",
      "image": "assets/Courtney Henry.png",
      "isFullMessage": false
    },
    {
      "name": "Annette Black",
      "message": "Aliquam Porta Nisi Dolor, Molestie Pellentesque Elit Molestie In.",
      "time": "12:23 pm",
      "image": "assets/Annette Black.png",
      "isFullMessage": true
    },
  ];

  const InboxScreen({super.key});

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
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              fit: BoxFit.cover,
            ),
          ),
          const Positioned(
            top: 60,
            left: 16,
            child: Text(
              "Inbox",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 24,
                color: Colors.black,
              ),
            ),
          ),
          Positioned.fill(
            top: 110,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: chats.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      ChatTile(
                        name: chats[index]["name"]!,
                        message: chats[index]["message"]!,
                        time: chats[index]["time"]!,
                        image: chats[index]["image"]!,
                        isFullMessage: chats[index]["isFullMessage"] ?? false,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ChatScreen(
                                    name: chats[index]["name"],
                                    image: chats[index]["image"],
                                  ),
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Image.asset(
                          "assets/dotted line.png",
                          width: 337.997,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}