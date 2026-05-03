import 'package:flutter/material.dart';

class MessengerPrompt extends StatelessWidget {
  final Map<String, String>? contact;
  final VoidCallback? onCall;
  final VoidCallback? onMessage;
  final bool idle;

  const MessengerPrompt({
    super.key,
    this.contact,
    this.onCall,
    this.onMessage,
    this.idle = false,
  });

  @override
  Widget build(BuildContext context) {
    if (idle) {
      return const Center(
        child: Text("Select a contact", style: TextStyle(color: Colors.white)),
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(contact!['name']!, style: const TextStyle(color: Colors.white, fontSize: 22)),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: onCall, child: const Text("Call")),
        ElevatedButton(onPressed: onMessage, child: const Text("Message")),
      ],
    );
  }
}