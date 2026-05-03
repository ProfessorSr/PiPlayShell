import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:developer' as developer;
import 'package:intl/intl.dart'; // Run `flutter pub add intl` for clean formatting

class TopBar extends StatefulWidget {
  final Function(Widget, String) onNavigate;
  final VoidCallback onBack;
  final VoidCallback onHome;
  final String title;
  final bool isRoot;

  const TopBar({
    super.key,
    required this.onNavigate,
    required this.onBack,
    required this.onHome,
    required this.title,
    required this.isRoot,
  });

  @override
  State<TopBar> createState() => _TopBarState();
}

class _TopBarState extends State<TopBar> {
  late Timer _timer;
  String _currentTime = "";

  @override
  void initState() {
    super.initState();
    _updateTime();
    // 1. Refresh the time every second
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateTime();
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // 2. Prevents memory leaks
    super.dispose();
  }

  void _updateTime() {
    final DateTime now = DateTime.now();
    setState(() {
      // 3. Generates accurate standard AM/PM time
      _currentTime = DateFormat('h:mm a').format(now);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 1. Left: Back, Home, and Title
          Row(
            children: [
              IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  color: widget.isRoot ? Colors.white24 : Colors.white,
                  size: 20,
                ),
                onPressed: widget.isRoot ? null : widget.onBack,
              ),
              IconButton(
                icon: const Icon(Icons.home, color: Colors.white, size: 24),
                onPressed: widget.onHome,
              ),
              const SizedBox(width: 8),
              Text(
                widget.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          // 2. Right: System Status Buttons
          Row(
            children: [
              // Time
              TextButton(
                onPressed: () => developer.log("Clock Pressed", name: 'phone.dialer'),
                child: Text(
                  _currentTime, // Hooked to accurate time state
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Wifi
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.wifi, color: Colors.white, size: 20),
                onPressed: () => widget.onNavigate(
                  const Center(
                    child: Text(
                      "Wifi Settings",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  "Wifi",
                ),
              ),
              // Bluetooth
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.bluetooth,
                  color: Colors.white,
                  size: 20,
                ),
                onPressed: () => widget.onNavigate(
                  const Center(
                    child: Text(
                      "Bluetooth Settings",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  "Bluetooth",
                ),
              ),
              // Cellular
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.signal_cellular_4_bar,
                  color: Colors.white,
                  size: 20,
                ),
                onPressed: () => widget.onNavigate(
                  const Center(
                    child: Text(
                      "Cellular Settings",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  "Cellular",
                ),
              ),
              // GPS Direction (NSEW)
              TextButton(
                onPressed: () => widget.onNavigate(
                  const Center(
                    child: Text(
                      "Compass/GPS Detail",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  "GPS",
                ),
                child: Row(
                  children: const [
                    SizedBox(width: 4),
                    Text(
                      "NW", // This will eventually come from your GPS backend
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
