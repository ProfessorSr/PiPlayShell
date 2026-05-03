import 'package:flutter/material.dart';

class InboxList extends StatelessWidget {
  final void Function(String chatKey) onOpen;

  const InboxList({super.key, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _item('Mom', onOpen),
        _item('Work', onOpen),
        _item('Alex', onOpen),
      ],
    );
  }

  Widget _item(String name, Function(String) onOpen) {
    return ListTile(
      title: Text(name, style: const TextStyle(color: Colors.white)),
      onTap: () => onOpen(name),
    );
  }
}