import 'package:flutter/material.dart';

class EmailPage extends StatefulWidget {
  const EmailPage({super.key});

  @override
  State<EmailPage> createState() => _EmailPageState();
}

class _EmailPageState extends State<EmailPage> {
  int _selectedIndex = 0;

  final List<Map<String, String>> _emails = [
    {
      "sender": "System Admin",
      "subject": "PiPlay Update Successful",
      "body":
          "Your PiPlay software has successfully updated to version 7.2. All hardware bridges and dashboard widgets are operating at full capacity.",
      "time": "10:30 AM",
    },
    {
      "sender": "Vehicle Diagnostics",
      "subject": "Engine Oil Life Warning",
      "body":
          "Warning: Your oil life has dropped below 15%. Please schedule an oil change at your earliest convenience to maintain optimal vehicle performance.",
      "time": "Yesterday",
    },
    {
      "sender": "GitHub Notifications",
      "subject": "Merge Request Approved",
      "body":
          "The pull request #402 for the requested transparent background feature has been reviewed and merged into the main branch by the maintainer.",
      "time": "Oct 28",
    },
  ];

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);
    final activeEmail = _emails[_selectedIndex];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Row(
        children: [
          // LEFT SIDE: Scannable Inbox
          Expanded(
            flex: 4,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                ),
              ),
              child: ListView.builder(
                itemCount: _emails.length,
                itemBuilder: (context, index) {
                  final email = _emails[index];
                  final isSelected = index == _selectedIndex;

                  return Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? neonCyan.withValues(alpha: 0.15)
                          : Colors.white.withValues(alpha: 0.03),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected ? neonCyan : Colors.transparent,
                      ),
                    ),
                    child: ListTile(
                      title: Text(
                        email['sender']!,
                        style: TextStyle(
                          color: isSelected ? neonCyan : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        email['subject']!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Text(
                        email['time']!,
                        style: const TextStyle(
                          color: Colors.white38,
                          fontSize: 10,
                        ),
                      ),
                      onTap: () => setState(() => _selectedIndex = index),
                    ),
                  );
                },
              ),
            ),
          ),

          // RIGHT SIDE: Reading Pane
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activeEmail['sender']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    activeEmail['subject']!,
                    style: const TextStyle(color: neonCyan, fontSize: 16),
                  ),
                  const Divider(color: Colors.white12, height: 30),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Text(
                        activeEmail['body']!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: _buildActionBtn(
                          "DELETE",
                          Colors.redAccent,
                          () {},
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildActionBtn(
                          "REPLY",
                          Colors.blueAccent,
                          () {},
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionBtn(String label, Color color, VoidCallback onTap) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withValues(alpha: 0.2),
        foregroundColor: color,
        side: BorderSide(color: color),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
      onPressed: onTap,
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
