import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ClocksPage extends StatefulWidget {
  const ClocksPage({super.key});

  @override
  State<ClocksPage> createState() => _ClocksPageState();
}

class _ClocksPageState extends State<ClocksPage> {
  late Timer _timer;
  DateTime _now = DateTime.now();

  final List<Map<String, dynamic>> _availableCities = [
    {"city": "LONDON", "offset": 1},
    {"city": "NEW YORK", "offset": -4},
    {"city": "TOKYO", "offset": 9},
    {"city": "PARIS", "offset": 2},
    {"city": "SYDNEY", "offset": 10},
    {"city": "DUBAI", "offset": 4},
  ];

  final List<Map<String, dynamic>> _activeClocks = [
    {"city": "LOCAL TIME", "offset": 0, "isLocal": true},
    {"city": "NEW YORK", "offset": -4, "isLocal": false},
    {"city": "LONDON", "offset": 1, "isLocal": false},
    {"city": "TOKYO", "offset": 9, "isLocal": false}, // Added 4th to complete top row
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "WORLD CLOCKS",
                  style: TextStyle(color: neonCyan, fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.bold),
                ),
                _buildAddClockDropdown(neonCyan),
              ],
            ),
            const SizedBox(height: 16),
            
            Expanded(
              child: GridView.builder(
                itemCount: _activeClocks.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // 4 columns wide
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.0, // Perfect circles require a 1:1 ratio
                ),
                itemBuilder: (context, index) {
                  final clock = _activeClocks[index];
                  final time = clock['isLocal'] 
                      ? _now 
                      : _now.toUtc().add(Duration(hours: clock['offset']));

                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.black, 
                      shape: BoxShape.circle, // Forces the container to be a circle
                      border: Border.all(
                        color: clock['isLocal'] 
                            ? neonCyan.withValues(alpha: 0.5) 
                            : Colors.white.withValues(alpha: 0.1),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.6),
                          blurRadius: 10,
                          spreadRadius: 1,
                          offset: const Offset(4, 6),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(width: double.infinity), // Centers column
                            Text(
                              clock['city'],
                              style: TextStyle(
                                color: clock['isLocal'] ? neonCyan : Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  DateFormat('hh:mm').format(time),
                                  style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w200),
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  DateFormat('ss').format(time),
                                  style: TextStyle(color: clock['isLocal'] ? neonCyan : Colors.white38, fontSize: 12),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              DateFormat('EEEE').format(time).toUpperCase(),
                              style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        if (!clock['isLocal'])
                          Positioned(
                            top: 20,
                            right: 20,
                            child: GestureDetector(
                              onTap: () {
                                setState(() => _activeClocks.removeAt(index));
                              },
                              child: const Icon(Icons.close, color: Colors.white38, size: 16),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddClockDropdown(Color neonCyan) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Map<String, dynamic>>(
          hint: const Text("ADD CITY", style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white70, size: 16),
          dropdownColor: Colors.black.withValues(alpha: 0.9),
          style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold),
          onChanged: (Map<String, dynamic>? selected) {
            if (selected != null) {
              bool alreadyExists = _activeClocks.any((element) => element['city'] == selected['city']);
              if (!alreadyExists) {
                setState(() {
                  _activeClocks.add({"city": selected['city'], "offset": selected['offset'], "isLocal": false});
                });
              }
            }
          },
          items: _availableCities.map<DropdownMenuItem<Map<String, dynamic>>>((Map<String, dynamic> value) {
            return DropdownMenuItem<Map<String, dynamic>>(
              value: value,
              child: Text(value['city']),
            );
          }).toList(),
        ),
      ),
    );
  }
}
