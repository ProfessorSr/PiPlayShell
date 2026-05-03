import 'dart:developer' as developer;
import 'package:flutter/material.dart';

class PhonePage extends StatefulWidget {
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  int _selectedTab = 0; // 0=Calls, 1=Messages, 2=Contacts
  String? _activeChatSender;
  Map<String, String>? _selectedContact;

  String _dialedNumber = '';
  final TextEditingController _msgController = TextEditingController();

  final List<Map<String, String>> _contacts = [
    {'name': 'Mom', 'phone': '(555) 123-4567'},
    {'name': 'Work', 'phone': '(555) 987-6543'},
    {'name': 'Alex', 'phone': '(555) 246-8101'},
    {'name': 'Sarah', 'phone': '(555) 369-1212'},
    {'name': 'Mike', 'phone': '(555) 555-0199'},
  ];

  final Map<String, List<Map<String, String>>> _chatHistories = {
    'Mom': [
      {'sender': 'them', 'text': 'Are you on your way?', 'time': '12:45 PM'},
      {'sender': 'me', 'text': 'Yes, just leaving now!', 'time': '12:46 PM'},
      {
        'sender': 'them',
        'text': 'Drive safe! Let me know when you arrive.',
        'time': '12:47 PM',
      },
    ],
    'Work': [
      {
        'sender': 'them',
        'text': 'The meeting is pushed to 2 PM.',
        'time': '10:15 AM',
      },
      {'sender': 'me', 'text': "Got it, I'll be prepared.", 'time': '10:30 AM'},
    ],
    'Alex': [
      {'sender': 'them', 'text': "Don't forget the milk!", 'time': 'Yesterday'},
      {'sender': 'me', 'text': 'Already picked it up 👍', 'time': 'Yesterday'},
    ],
  };

  @override
  void dispose() {
    _msgController.dispose();
    super.dispose();
  }

  void _onKeyPress(String value) => setState(() => _dialedNumber += value);

  void _onBackspace() {
    if (_dialedNumber.isNotEmpty) {
      setState(() {
        _dialedNumber = _dialedNumber.substring(0, _dialedNumber.length - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Row(
        children: [
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (_activeChatSender == null && _selectedContact == null)
                    Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                      child: Row(
                        children: [
                          _buildModeButton(
                            'Calls',
                            _selectedTab == 0,
                            () => setState(() => _selectedTab = 0),
                          ),
                          _buildModeButton(
                            'Messages',
                            _selectedTab == 1,
                            () => setState(() => _selectedTab = 1),
                          ),
                          _buildModeButton(
                            'Contacts',
                            _selectedTab == 2,
                            () => setState(() => _selectedTab = 2),
                          ),
                        ],
                      ),
                    )
                  else
                    SizedBox(
                      height: 44,
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: neonCyan,
                              size: 20,
                            ),
                            onPressed: () => setState(() {
                              _activeChatSender = null;
                              _selectedContact = null;
                            }),
                          ),
                          Text(
                            _activeChatSender ?? _selectedContact!['name']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  Expanded(child: _buildMainContent()),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      _selectedTab == 0
                          ? 'Recents'
                          : _selectedTab == 1
                          ? 'Inbox'
                          : 'Contacts',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(child: _buildRightPaneContent()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    if (_activeChatSender != null) return _buildChatThread();
    if (_selectedContact != null) return _buildContactDetails();

    switch (_selectedTab) {
      case 0:
        return _buildDialer();
      case 1:
        return _buildMessengerPrompt();
      case 2:
        return _buildContactsHome();
      default:
        return _buildDialer();
    }
  }

  Widget _buildRightPaneContent() {
    switch (_selectedTab) {
      case 0:
        return _buildRecentsList();
      case 1:
        return _buildInboxList();
      case 2:
        return _buildContactsList();
      default:
        return _buildRecentsList();
    }
  }

  Widget _buildModeButton(String title, bool isActive, VoidCallback onTap) {
    const Color neonCyan = Color(0xFF00F2FE);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive
                ? neonCyan.withValues(alpha: 0.2)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            title,
            style: TextStyle(
              color: isActive ? neonCyan : Colors.white60,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactsHome() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.contacts, color: Colors.white24, size: 64),
        SizedBox(height: 16),
        Text(
          'Select a contact on the right to view details',
          style: TextStyle(color: Colors.white60),
        ),
      ],
    );
  }

  Widget _buildContactDetails() {
    final contact = _selectedContact!;
    const Color neonCyan = Color(0xFF00F2FE);

    return Center(
      child: Container(
        padding: const EdgeInsets.all(28),
        constraints: const BoxConstraints(maxWidth: 420),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: neonCyan.withValues(alpha: 0.08),
              blurRadius: 30,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Avatar
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: neonCyan.withValues(alpha: 0.25),
                    blurRadius: 18,
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 46,
                backgroundColor: neonCyan.withValues(alpha: 0.15),
                child: Text(
                  contact['name']![0],
                  style: const TextStyle(
                    color: neonCyan,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

            Text(
              contact['name']!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              contact['phone']!,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
                letterSpacing: 0.5,
              ),
            ),

            const SizedBox(height: 28),

            // Action Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildActionButton(Icons.call, 'Call', () {
                  setState(() {
                    _selectedTab = 0;
                    _dialedNumber = contact['phone']!.replaceAll(
                      RegExp(r'[^0-9]'),
                      '',
                    );
                    _selectedContact = null;
                  });
                }),
                const SizedBox(width: 14),
                _buildActionButton(Icons.message, 'Message', () {
                  setState(() {
                    _selectedTab = 1;
                    _activeChatSender = contact['name'];
                    _selectedContact = null;
                  });
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    const Color neonCyan = Color(0xFF00F2FE);
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: neonCyan.withValues(alpha: 0.2),
        foregroundColor: neonCyan,
        side: const BorderSide(color: neonCyan),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(label),
    );
  }

  Widget _buildContactsList() {
    return ListView(
      children: _contacts
          .map(
            (contact) => _buildListItem(
              contact['name']!,
              contact['phone']!,
              Icons.person_outline,
              Colors.cyanAccent,
              contact['name'],
            ),
          )
          .toList(),
    );
  }

  Widget _buildDialer() {
    return LayoutBuilder(
      builder: (context, constraints) {
        const double actionBarHeight = 35.0;
        final double gridHeight = constraints.maxHeight - 84;

        return Column(
          children: [
            SizedBox(
              height: 30,
              child: Center(
                child: Text(
                  _dialedNumber,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            SizedBox(
              height: gridHeight,
              child: GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 6,
                crossAxisSpacing: 20,
                childAspectRatio: (constraints.maxWidth / 3) / (gridHeight / 4),
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  ...[
                    '1',
                    '2',
                    '3',
                    '4',
                    '5',
                    '6',
                    '7',
                    '8',
                    '9',
                    '*',
                    '0',
                    '#',
                  ].map((val) => _buildPadButton(val, () => _onKeyPress(val))),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: actionBarHeight,
              child: Row(
                children: [
                  Expanded(
                    child: _buildPadButton(
                      '⌫',
                      _onBackspace,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: _buildPadButton(
                      'CALL',
                      () => developer.log('Calling...', name: 'phone.dialer'),
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMessengerPrompt() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.forum, color: Colors.white24, size: 64),
        SizedBox(height: 16),
        Text(
          'Select a conversation on the right to view messages',
          style: TextStyle(color: Colors.white60),
        ),
      ],
    );
  }

  Widget _buildChatThread() {
    final history = _chatHistories[_activeChatSender] ?? [];
    const Color appleBlue = Color(0xFF007AFF);
    const Color neonCyan = Color(0xFF00F2FE);

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            reverse: true,
            itemCount: history.length,
            itemBuilder: (context, index) {
              final msg = history[history.length - 1 - index];
              final isMe = msg['sender'] == 'me';

              return Align(
                alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  constraints: const BoxConstraints(maxWidth: 300),
                  decoration: BoxDecoration(
                    color: isMe
                        ? appleBlue
                        : Colors.black.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(16),
                    border: isMe
                        ? null
                        : Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                  ),
                  child: Column(
                    crossAxisAlignment: isMe
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                      Text(
                        msg['text']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        msg['time']!,
                        style: TextStyle(
                          color: isMe
                              ? Colors.white.withValues(alpha: 0.7)
                              : Colors.white38,
                          fontSize: 9,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 55,
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: neonCyan.withValues(alpha: 0.2),
              foregroundColor: neonCyan,
              side: const BorderSide(color: neonCyan),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 0,
            ),
            onPressed: () {
              setState(() {
                _chatHistories.putIfAbsent(_activeChatSender!, () => []);
                _chatHistories[_activeChatSender]!.add({
                  'sender': 'me',
                  'text': 'Sent via voice command.',
                  'time': 'Just now',
                });
              });
            },
            icon: const Icon(Icons.mic, size: 24),
            label: const Text(
              'Tap to Talk',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPadButton(String label, VoidCallback onPressed, {Color? color}) {
    return Container(
      decoration: BoxDecoration(
        color: color ?? Colors.black,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.6),
            blurRadius: 5,
            spreadRadius: 1,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
          padding: EdgeInsets.zero,
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildRecentsList() {
    return ListView(
      children: [
        _buildListItem(
          'Mom',
          'Mobile • 2m ago',
          Icons.call_made,
          Colors.greenAccent,
          null,
        ),
        _buildListItem(
          'Work',
          'Desk • 1h ago',
          Icons.call_received,
          Colors.greenAccent,
          null,
        ),
        _buildListItem(
          'Alex',
          'Mobile • Yesterday',
          Icons.call_missed,
          Colors.redAccent,
          null,
        ),
      ],
    );
  }

  Widget _buildInboxList() {
    return ListView(
      children: [
        _buildListItem(
          'Mom',
          'Are you on your way? • 12:47 PM',
          Icons.chat_bubble_outline,
          Colors.blueAccent,
          'Mom',
        ),
        _buildListItem(
          'Work',
          'The meeting is pushed to... • 10:30 AM',
          Icons.chat_bubble_outline,
          Colors.blueAccent,
          'Work',
        ),
        _buildListItem(
          'Alex',
          "Don't forget the milk! • Yesterday",
          Icons.chat_bubble_outline,
          Colors.blueAccent,
          'Alex',
        ),
      ],
    );
  }

  Widget _buildListItem(
    String title,
    String subtitle,
    IconData icon,
    Color iconColor,
    String? chatKey,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 6,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: iconColor, size: 20),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.white24),
        onTap: () {
          if (_selectedTab == 2) {
            final contact = _contacts.firstWhere(
              (c) => c['name'] == title,
              orElse: () => {'name': title, 'phone': subtitle},
            );
            setState(() => _selectedContact = contact);
          } else if (chatKey != null) {
            setState(() => _activeChatSender = chatKey);
          }
        },
      ),
    );
  }
}
