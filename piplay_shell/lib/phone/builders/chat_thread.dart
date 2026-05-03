import 'package:flutter/material.dart';

class ChatThread extends StatelessWidget {
  final List<Map<String, String>> history;
  final VoidCallback onSendVoice;

  const ChatThread({
    super.key,
    required this.history,
    required this.onSendVoice,
  });

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF007AFF);

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            reverse: true,
            itemCount: history.length,
            itemBuilder: (_, i) {
              final msg = history[history.length - 1 - i];
              final me = msg['sender'] == 'me';

              return Align(
                alignment: me ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.all(4),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: me ? blue : Colors.black54,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(msg['text']!, style: const TextStyle(color: Colors.white)),
                ),
              );
            },
          ),
        ),
        ElevatedButton.icon(
          onPressed: onSendVoice,
          icon: const Icon(Icons.mic),
          label: const Text("Tap to Talk"),
        ),
      ],
    );
  }
}