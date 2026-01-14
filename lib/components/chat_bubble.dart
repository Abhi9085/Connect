// import 'package:flutter/material.dart';

// class ChatBubble extends StatelessWidget {
//   final String message;
//   final bool isCurrentUser;
//   const ChatBubble({super.key, required this.message, required this.isCurrentUser});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: isCurrentUser ? Colors.green : Colors.grey.shade500,
//         borderRadius: BorderRadius.circular(12)
//       ),
//       padding: const EdgeInsets.all(16),
//       margin: const EdgeInsets.symmetric(vertical: 2.5, horizontal: 25),
//       child: Text(
//         message,
//         style: TextStyle(color: Colors.white),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isCurrentUser;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isCurrentUser,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
          isCurrentUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        margin: const EdgeInsets.symmetric(vertical: 4),
        constraints: const BoxConstraints(maxWidth: 260),

        decoration: BoxDecoration(
          color: isCurrentUser ? const Color.fromARGB(218, 240, 103, 45) : Colors.grey.shade300,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft:
                isCurrentUser ? const Radius.circular(18) : Radius.zero,
            bottomRight:
                isCurrentUser ? Radius.zero : const Radius.circular(18),
          ),
        ),

        child: Text(
          message,
          style: TextStyle(
            color: isCurrentUser ? Colors.white : Colors.black87,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
