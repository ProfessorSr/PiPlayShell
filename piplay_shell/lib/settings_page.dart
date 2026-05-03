import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  int _selectedIndex = 0;

  // Settings Categories
  final List<Map<String, dynamic>> _categories = [
    {"label": "Display", "icon": Icons.desktop_windows},
    {"label": "Audio", "icon": Icons.volume_up},
    {"label": "Connectivity", "icon": Icons.wifi},
    {"label": "Vehicle Integration", "icon": Icons.directions_car},
    {"label": "System & Docker", "icon": Icons.memory},
  ];

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);
    const Color deepBlue = Color(0xFF0274FF);

    return Scaffold(
      backgroundColor: Colors.transparent, // Background image shows through
      body: Row(
        children: [
          // 1. LEFT SIDE: macOS-style Sidebar
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: ListView.builder(
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final item = _categories[index];
                  final isSelected = index == _selectedIndex;

                  return GestureDetector(
                    onTap: () => setState(() => _selectedIndex = index),
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? neonCyan.withValues(alpha: 0.15)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            item['icon'],
                            color: isSelected ? neonCyan : Colors.white70,
                            size: 18,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            item['label'],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.white70,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // 2. RIGHT SIDE: Settings Dynamic Content Pane
          Expanded(
            flex: 7,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _categories[_selectedIndex]['label'].toUpperCase(),
                    style: const TextStyle(
                      color: neonCyan,
                      fontSize: 12,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(color: Colors.white12, height: 24),
                  Expanded(
                    child: SingleChildScrollView(
                      child: _buildRightContent(
                        _selectedIndex,
                        neonCyan,
                        deepBlue,
                      ),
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

  // Dictates which heavy settings view shows on the right
  Widget _buildRightContent(int index, Color neonCyan, Color deepBlue) {
    switch (index) {
      case 0:
        return Column(
          children: [
            _buildToggleRow(
              "Dark Mode",
              "Auto-activates based on time",
              true,
              neonCyan,
            ),
            _buildToggleRow(
              "Accent Lighting",
              "Fills UI with neon ambient glow",
              true,
              neonCyan,
            ),
            _buildSliderRow("Dashboard Brightness", 0.8, neonCyan),
          ],
        );
      case 1:
        return Column(
          children: [
            _buildSliderRow("Master Volume", 0.6, deepBlue),
            _buildToggleRow(
              "Equalizer Active",
              "Locks hardware gain controls",
              true,
              deepBlue,
            ),
          ],
        );
      case 2:
        return Column(
          children: [
            _buildToggleRow(
              "Wi-Fi",
              "Scanning for local networks...",
              true,
              neonCyan,
            ),
            _buildToggleRow(
              "Bluetooth",
              "Connected to iPhone 15",
              true,
              neonCyan,
            ),
            _buildToggleRow(
              "Hotspot",
              "Shares active telemetry with Pi",
              false,
              neonCyan,
            ),
          ],
        );
      default:
        return Column(
          children: [
            _buildToggleRow(
              "Active Module",
              "Module is operating normally",
              true,
              neonCyan,
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                "Additional parameters hidden",
                style: TextStyle(color: Colors.white38),
              ),
            ),
          ],
        );
    }
  }

  Widget _buildToggleRow(
    String title,
    String subtitle,
    bool value,
    Color activeColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.white38, fontSize: 11),
              ),
            ],
          ),
                    Switch(
            value: value,
            onChanged: (val) {},
            // FIX: Changed activeColor to activeThumbColor
            activeThumbColor: activeColor, 
            activeTrackColor: activeColor.withValues(alpha: 0.3),
            inactiveThumbColor: Colors.white54,
            inactiveTrackColor: Colors.white10,
          ),

        ],
      ),
    );
  }

  Widget _buildSliderRow(String title, double value, Color activeColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          SizedBox(
            width: 200,
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: activeColor,
                inactiveTrackColor: Colors.white10,
                thumbColor: Colors.white,
                overlayColor: activeColor.withValues(alpha: 0.2),
              ),
              child: Slider(value: value, onChanged: (val) {}),
            ),
          ),
        ],
      ),
    );
  }
}
