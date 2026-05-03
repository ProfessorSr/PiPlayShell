import 'dart:math' as math;
import 'package:flutter/material.dart';

class VehiclePage extends StatefulWidget {
  const VehiclePage({super.key});

  @override
  State<VehiclePage> createState() => _VehiclePageState();
}

class _VehiclePageState extends State<VehiclePage> {
  final double _speed = 55.0;
  final double _rpm = 3400.0;
  final int _fuel = 68;
  final int _temp = 195;

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);
    const Color deepBlue = Color(0xFF0274FF);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          // 1. MAIN GAUGE CLUSTER
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40.0,
                vertical: 15.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // SPEED ARC (Left)
                  Expanded(
                    child: CustomPaint(
                      painter: ArcGaugePainter(
                        value: _speed,
                        maxValue: 140,
                        glowColor: neonCyan,
                        label: "MPH",
                        isLeft: true,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _speed.toInt().toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 72, // Increased from 56
                                fontWeight: FontWeight.w900, // Thicker font
                              ),
                            ),
                            const Text(
                              "SPEED",
                              style: TextStyle(
                                color: neonCyan,
                                fontSize: 10,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // CENTER TELEMETRY & GEAR
                  Container(
                    width: 150,
                    height: 150, // Constrained container
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(
                        alpha: 0.25,
                      ), // Dark opaque glass
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.15),
                        width: 1.0,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.6),
                          blurRadius: 10,
                          spreadRadius: 1,
                          offset: const Offset(4, 6), // Physical drop shadow
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "DRIVE",
                          style: TextStyle(
                            color: Colors.white38,
                            fontSize: 12,
                            letterSpacing: 2,
                          ),
                        ),
                        // Removed SizedBox height to pull letter up
                        Text(
                          "D",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 76, // Shrunk from 84 to prevent overflow
                            fontWeight: FontWeight.bold,
                            height:
                                1.0, // Forces the font bounds to match the font size
                            shadows: [
                              Shadow(
                                color: neonCyan.withValues(alpha: 0.5),
                                blurRadius: 15,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 2),
                        // const Text("TRACTION: OK", style: TextStyle(color: Colors.greenAccent, fontSize: 10, letterSpacing: 1)),
                      ],
                    ),
                  ),

                  // RPM ARC (Right)
                  Expanded(
                    child: CustomPaint(
                      painter: ArcGaugePainter(
                        value: _rpm,
                        maxValue: 8000,
                        glowColor: deepBlue,
                        label: "RPM",
                        isLeft: false,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              (_rpm / 1000).toStringAsFixed(1),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 72, // Increased from 56
                                fontWeight: FontWeight.w900, // Thicker font
                              ),
                            ),
                            const Text(
                              "x1000",
                              style: TextStyle(
                                color: deepBlue,
                                fontSize: 10,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. BOTTOM INDICATOR BAR
          Container(
            height: 60,
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.6),
                  blurRadius: 8,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildIndicator(Icons.oil_barrel, "OIL", Colors.white70),
                _buildIndicator(
                  Icons.battery_charging_full,
                  "14.2V",
                  Colors.greenAccent,
                ),
                _buildIndicator(Icons.thermostat, "$_temp°F", Colors.white70),
                _buildIndicator(
                  Icons.local_gas_station,
                  "$_fuel%",
                  Colors.white70,
                ),
                _buildIndicator(Icons.minor_crash, "SRS", Colors.redAccent),
                _buildIndicator(Icons.tire_repair, "TPMS", Colors.white38),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicator(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: color.withValues(alpha: 0.8),
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class ArcGaugePainter extends CustomPainter {
  final double value;
  final double maxValue;
  final Color glowColor;
  final String label;
  final bool isLeft;

  ArcGaugePainter({
    required this.value,
    required this.maxValue,
    required this.glowColor,
    required this.label,
    required this.isLeft,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width / 2, size.height / 2) - 10;

    final startAngle = isLeft ? math.pi * 0.75 : math.pi * 1.5;
    final sweepAngle = math.pi * 0.75;

    final paintBase = Paint()
      ..color = Colors.white10
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0;

    final paintValue = Paint()
      ..color = glowColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round;

    final paintGlow = Paint()
      ..color = glowColor.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14.0
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      paintBase,
    );

    final activeSweep = (value / maxValue) * sweepAngle;

    if (activeSweep > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        activeSweep,
        false,
        paintGlow,
      );
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        activeSweep,
        false,
        paintValue,
      );
    }
  }

  @override
  bool shouldRepaint(covariant ArcGaugePainter oldDelegate) {
    return oldDelegate.value != value;
  }
}
