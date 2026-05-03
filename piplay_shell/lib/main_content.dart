import 'package:flutter/material.dart';
import 'package:piplay_shell/clocks_page.dart';

import 'avin_page.dart';
import 'weather_page.dart';
import 'settings_page.dart';
import 'phone/phone_page.dart';
import 'calendar_page.dart';
import 'vehicle_page.dart';
import 'nav_page.dart';
import 'radio_page.dart';
import 'email_page.dart';

class MainContent extends StatefulWidget {
  final Function(Widget, String) onNavigate;

  const MainContent({
    super.key,
    required this.onNavigate,
  });

  @override
  State<MainContent> createState() => _MainContentState();
}

class _MainContentState extends State<MainContent> {
  String? _activePressedTitle;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const double topBuffer = 10.0;
        const double bottomBuffer = 10.0;

        final double unitW = constraints.maxWidth / 32;
        final double unitH =
            (constraints.maxHeight - topBuffer - bottomBuffer) / 15;

        const double w = 5.1;
        const double h = 4.25;

        return Container(
          color: Colors.transparent,
          padding: const EdgeInsets.only(
            top: topBuffer,
            bottom: bottomBuffer,
          ),
          child: Stack(
            children: [
              // ---------------- ROW 1 ----------------
              _buildPressableWidget(
                "assets/phone.png",
                0,
                0,
                w,
                h,
                unitW,
                unitH,
                const PhonePage(),
                "Phone",
              ),

              // 👇 Navigation moved right of Phone
              _buildPressableWidget(
                "assets/navigation.png",
                5.5,
                0,
                w,
                h,
                unitW,
                unitH,
                const NavPage(),
                "Navigation",
              ),

              _buildPressableWidget(
                "assets/clock.png",
                21.4,
                0,
                w,
                h,
                unitW,
                unitH,
                const ClocksPage(),
                "Clock",
              ),

              _buildPressableWidget(
                "assets/calendar.png",
                26.9,
                0,
                w,
                h,
                unitW,
                unitH,
                const CalendarPage(),
                "Calendar",
              ),

              // ---------------- ROW 2 ----------------
              _buildPressableWidget(
                "assets/vehicle.png",
                0,
                5,
                w,
                h,
                unitW,
                unitH,
                const VehiclePage(),
                "Vehicle",
              ),

              _buildPressableWidget(
  "assets/radio.png",
  5.5,
  5,
  w,
  h, // ✅ THIS WAS MISSING
  unitW,
  unitH,
  const RadioPage(),
  "Radio",
),

              _buildPressableWidget(
                "assets/email.png",
                21.4,
                5,
                w,
                h,
                unitW,
                unitH,
                const EmailPage(),
                "Email",
              ),

              _buildPressableWidget(
                "assets/weather.png",
                26.9,
                5,
                w,
                h,
                unitW,
                unitH,
                const WeatherPage(),
                "Weather",
              ),

              // ---------------- ROW 3 ----------------
              _buildPressableWidget(
                "assets/avin.png",
                0,
                10,
                w,
                h,
                unitW,
                unitH,
                const AVInPage(),
                "AV IN",
              ),

              _buildPressableWidget(
                "assets/settings.png",
                26.9,
                10,
                w,
                h,
                unitW,
                unitH,
                const SettingsPage(),
                "Settings",
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPressableWidget(
    String assetPath,
    double col,
    double row,
    double w,
    double h,
    double unitW,
    double unitH,
    Widget targetPage,
    String pageTitle,
  ) {
    final bool isPressed = _activePressedTitle == pageTitle;

    return Positioned(
      left: col * unitW,
      top: row * unitH,
      width: w * unitW,
      height: h * unitH,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _activePressedTitle = pageTitle),
        onTapCancel: () => setState(() => _activePressedTitle = null),
        onTapUp: (_) {
          setState(() => _activePressedTitle = null);
          widget.onNavigate(targetPage, pageTitle);
        },
        child: AnimatedScale(
          scale: isPressed ? 0.94 : 1.0,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            curve: Curves.easeOut,
            margin: const EdgeInsets.all(5.0),
            decoration: BoxDecoration(
              color: Colors.black.withValues(
                alpha: isPressed ? 0.4 : 0.25,
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isPressed
                    ? const Color(0xFF00F2FE).withValues(alpha: 0.6)
                    : Colors.white.withValues(alpha: 0.15),
                width: isPressed ? 1.5 : 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.6),
                  blurRadius: isPressed ? 4 : 10,
                  spreadRadius: 1,
                  offset: isPressed
                      ? const Offset(1, 2)
                      : const Offset(4, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Center(
                child: Transform.scale(
                  scale: 0.85,
                  child: Image.asset(
                    assetPath,
                    fit: BoxFit.contain,
                    alignment: Alignment.center,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.broken_image,
                        color: Colors.white24,
                        size: 20,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}