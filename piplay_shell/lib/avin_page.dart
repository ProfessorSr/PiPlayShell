import 'package:flutter/material.dart';

class AVInPage extends StatelessWidget {
  const AVInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: const Center(
        child: Text("AV IN Feed", style: TextStyle(color: Colors.white, fontSize: 32)),
      ),
    );
  }
}
