import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  final DateTime _selectedDate = DateTime.now();

  // Mock events for the car dashboard
  final List<Map<String, String>> _todayEvents = [
    {
      "time": "08:30 AM",
      "title": "Morning Commute",
      "desc": "Check traffic routes to work",
    },
    {
      "time": "12:00 PM",
      "title": "Lunch Meeting",
      "desc": "Meet Alex at Downtown Bistro",
    },
    {"time": "05:30 PM", "title": "Gym Session", "desc": "Leg day routine"},
  ];

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);
    const Color deepBlue = Color(0xFF0274FF);

    return Scaffold(
      backgroundColor: Colors.transparent, // Background shows through
      body: Row(
        children: [
          // 1. LEFT SIDE: Today's Agenda
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "TODAY'S AGENDA",
                    style: TextStyle(
                      color: neonCyan,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('EEEE, MMMM d').format(_selectedDate),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w200,
                    ),
                  ),
                  const Divider(color: Colors.white12, height: 24),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _todayEvents.length,
                      itemBuilder: (context, index) {
                        final event = _todayEvents[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.03),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 4,
                                height: 35,
                                decoration: BoxDecoration(
                                  color: index == 1 ? deepBlue : neonCyan,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      event['title']!,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      "${event['time']} • ${event['desc']}",
                                      style: const TextStyle(
                                        color: Colors.white60,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  // Add Event Button
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: neonCyan.withValues(alpha: 0.15),
                        foregroundColor: neonCyan,
                        side: const BorderSide(color: neonCyan),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text(
                        "ADD EVENT",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. RIGHT SIDE: Monthly Grid
          Expanded(
            flex: 5,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: deepBlue.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
              ),
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Month Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        DateFormat(
                          'MMMM yyyy',
                        ).format(_selectedDate).toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.chevron_left,
                              color: neonCyan,
                            ),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.chevron_right,
                              color: neonCyan,
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Weekdays Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: ["S", "M", "T", "W", "T", "F", "S"].map((day) {
                      return SizedBox(
                        width: 30,
                        child: Text(
                          day,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white38,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  // Calendar Grid
                  Expanded(
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 7,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 1.2,
                          ),
                      itemCount: 35, // 5 weeks
                      itemBuilder: (context, index) {
                        int day = index - 2; // Mock offset
                        bool isCurrentDay = day == 2; // Simulating today
                        bool isDummyDate = day < 1 || day > 31;

                        return Container(
                          decoration: BoxDecoration(
                            color: isCurrentDay
                                ? neonCyan.withValues(alpha: 0.15)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isCurrentDay
                                  ? neonCyan
                                  : Colors.transparent,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              isDummyDate ? "" : day.toString(),
                              style: TextStyle(
                                color: isCurrentDay
                                    ? neonCyan
                                    : (isDummyDate
                                          ? Colors.white12
                                          : Colors.white70),
                                fontWeight: isCurrentDay
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
