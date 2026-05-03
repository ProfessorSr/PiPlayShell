import 'package:flutter/material.dart';

class ContactsList extends StatelessWidget {
  final List<Map<String, String>> contacts;
  final void Function(Map<String, String>) onTap;

  const ContactsList({
    super.key,
    required this.contacts,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: contacts
          .map(
            (c) => ListTile(
              title: Text(c['name']!, style: const TextStyle(color: Colors.white)),
              subtitle: Text(c['phone']!, style: const TextStyle(color: Colors.white70)),
              onTap: () => onTap(c),
            ),
          )
          .toList(),
    );
  }
}