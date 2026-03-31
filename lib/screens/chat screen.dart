import 'package:flutter/material.dart';
import '../widgets/chat bubble.dart';

class ChatScreen extends StatelessWidget {
  final String name;
  final String image;

  const ChatScreen({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8E6DD),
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

          // Chat Header
          Positioned(
            top: 57,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Image.asset(
                "assets/arrow.png",
                width: 25,
                height: 25.38,
              ),
            ),
          ),

          Positioned(
            top: 47,
            left: 51,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage(image),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                    const Text(
                      "Online",
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 11.82,
                        color: Color(0x80000000),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),


          Positioned(
            top: 107,
            left: 0,
            right: 0,
            bottom: 0, // Fully extends till bottom
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: SingleChildScrollView(
                        reverse: false, // Messages in correct order
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 15), // Space before first message
                            ChatBubble(
                              message: "Hey, How's It Going?",
                              time: "7:12 Min",
                              isSentByMe: false,
                            ),
                            SizedBox(height: 2), // Less space between time & next message
                            ChatBubble(
                              message: "Not Too Bad, Just Trying To Survive This Week. You?",
                              time: "7:12 Min",
                              isSentByMe: true,
                            ),
                            SizedBox(height: 2),
                            ChatBubble(
                              message: "I Feel You, It's Been A Crazy One. Anything Exciting Happen?",
                              time: "7:12 Min",
                              isSentByMe: false,
                            ),
                            SizedBox(height: 2),
                            ChatBubble(
                              message: "Well, I Got A Promotion At Work! Finally, Some Good News.",
                              time: "7:12 Min",
                              isSentByMe: true,
                            ),
                            SizedBox(height: 2),
                            ChatBubble(
                              message: "Not Too Bad, Just Trying To Survive This Week. You?",
                              time: "7:12 Min",
                              isSentByMe: true,
                            ),
                            SizedBox(height: 2),
                            ChatBubble(
                              message: "Hey, How's It Going?",
                              time: "7:12 Min",
                              isSentByMe: false,
                            ),
                            SizedBox(height: 2),
                            ChatBubble(
                              message: "I Feel You, It's Been A Crazy One. Anything Exciting Happen?",
                              time: "7:12 Min",
                              isSentByMe: false,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),


                  Container(
                    height: 64.47,
                    margin: const EdgeInsets.only(bottom: 20, left: 17, right: 17),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(164),
                      border: Border.all(color: const Color(0xFFF1F2F6), width: 1),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 20),
                        const Expanded(
                          child: TextField(
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color(0xFF301820),
                            ),
                            decoration: InputDecoration(
                              hintText: "Type Message",
                              hintStyle: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color(0xFF301820),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Container(
                          width: 33.29,
                          height: 33.24,
                          margin: const EdgeInsets.only(right: 10),
                          decoration: const BoxDecoration(
                            color: Color(0xFF301820),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Image.asset(
                              "assets/send.png",
                              width: 16.14,
                              height: 16,
                            ),
                          ),
                        ),
                      ],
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
