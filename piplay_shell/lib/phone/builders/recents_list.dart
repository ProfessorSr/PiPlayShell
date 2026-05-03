import 'package:flutter/material.dart';

class RecentsList extends StatelessWidget {
  final List<Map<String, String>> contacts;

  const RecentsList({super.key, required this.contacts});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: contacts
          .map(
            (c) => ListTile(
              title: Text(c['name']!, style: const TextStyle(color: Colors.white)),
              subtitle: Text(c['phone']!, style: const TextStyle(color: Colors.white70)),
            ),
          )
          .toList(),
    );
  }
}