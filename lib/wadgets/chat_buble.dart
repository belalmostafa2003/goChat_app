import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message.dart';
import 'package:chat_bubbles/bubbles/bubble_special_three.dart';
import 'package:flutter/material.dart';

class ChatBuble extends StatelessWidget {
  const ChatBuble({required this.message, super.key});
  final Message message;
  @override
  Widget build(BuildContext context) {
    return BubbleSpecialThree(
      text: message.message,
      color: kPrimaryColor,
      textStyle: TextStyle(color: Colors.white, fontSize: 16),
    );
  }
}

class ChatBubleFrind extends StatelessWidget {
  const ChatBubleFrind({required this.message, super.key});
  final Message message;
  @override
  Widget build(BuildContext context) {
    return BubbleSpecialThree(
      text: message.message,
      color: Color(0xFFE8E8EE),
      isSender: false,
    );
  }
}






//  Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Align(
//         alignment: Alignment.centerLeft,
//         child: Container(
//           padding: EdgeInsets.only(left: 16, top: 16, bottom: 16, right: 16),
//           margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(32),
//               topRight: Radius.circular(32),
//               bottomRight: Radius.circular(32),
//             ),
//             color: kPrimaryColor,
//           ),

//           child: Text(
//             message.message,
//             style: TextStyle(color: Colors.white, fontSize: 16),
//           ),
          
//         ),
        
//       ),
//     );




