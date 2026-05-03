import 'package:flutter/material.dart';

class RadioPage extends StatefulWidget {
  const RadioPage({super.key});

  @override
  State<RadioPage> createState() => _RadioPageState();
}

class _RadioPageState extends State<RadioPage> {
  bool _isFm = true;
  double _currentStation = 101.1;
    final bool _isStereo = true; // Hardcoded true for mock FM
  bool _isRdsOn = true;  // Toggle for Action Data Services
  bool _isAfOn = false;  // Toggle for Alternative Frequency


  // Track the custom saved presets
  final List<double> _fmPresets = [88.5, 95.5, 101.1];
  final List<int> _amPresets = [620, 1130];

  void _tuneUp() {
    setState(() {
      _currentStation = _isFm ? _currentStation + 0.2 : _currentStation + 10;
      if (_isFm && _currentStation > 107.9) _currentStation = 87.5;
      if (!_isFm && _currentStation > 1700) _currentStation = 530;
    });
  }

  void _tuneDown() {
    setState(() {
      _currentStation = _isFm ? _currentStation - 0.2 : _currentStation - 10;
      if (_isFm && _currentStation < 87.5) _currentStation = 107.9;
      if (!_isFm && _currentStation < 530) _currentStation = 1700;
    });
  }

  void _savePreset() {
    setState(() {
      if (_isFm) {
        if (!_fmPresets.contains(_currentStation)) {
          _fmPresets.add(_currentStation);
          _fmPresets.sort();
        }
      } else {
        int amStat = _currentStation.toInt();
        if (!_amPresets.contains(amStat)) {
          _amPresets.add(amStat);
          _amPresets.sort();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);
    const Color deepBlue = Color(0xFF0274FF);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- TOP & MIDDLE: Floating Telemetry & Controls ---
            Expanded(
              child: Row(
                children: [
                  // 1. LEFT: Band & Navigation (AM/FM Floating Buttons)
                  Container(
                    width: 70,
                    margin: const EdgeInsets.only(right: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildModeCircle(
                          "FM",
                          _isFm,
                          () => setState(() => _isFm = true),
                          neonCyan,
                        ),
                        const SizedBox(height: 16),
                        _buildModeCircle(
                          "AM",
                          !_isFm,
                          () => setState(() => _isFm = false),
                          deepBlue,
                        ),
                      ],
                    ),
                  ),

                                    // 2. CENTER: Main Frequency & Track Info Telemetry Tile
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16), // Squeezed padding slightly for indicators
                      decoration: BoxDecoration(
                        color: Colors.black, 
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.6),
                            blurRadius: 12,
                            spreadRadius: 2,
                            offset: const Offset(4, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Top Status: Signal Strength & Tuner Type
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.signal_cellular_alt, color: Colors.greenAccent, size: 16),
                                  const SizedBox(width: 4),
                                  const Text("STRENGTH: EXCELLENT", style: TextStyle(color: Colors.greenAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              Text(
                                _isFm ? "TUNER: DSP-PLL" : "TUNER: SUPERHET",
                                style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),

                          // NEW: RDS Feature Indicators (Stereo, RDS, AF)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // 1. Stereo Indicator (Auto-disables on AM)
                              _buildIndicatorPill("STEREO", _isStereo && _isFm, Colors.redAccent, () {}),
                              const SizedBox(width: 8),
                              
                              // 2. RDS Indicator (Tap to toggle)
                              _buildIndicatorPill("RDS", _isRdsOn, Colors.orangeAccent, () {
                                setState(() => _isRdsOn = !_isRdsOn);
                              }),
                              const SizedBox(width: 8),
                              
                              // 3. AF Indicator (Tap to toggle)
                              _buildIndicatorPill("AF", _isAfOn, neonCyan, () {
                                setState(() => _isAfOn = !_isAfOn);
                              }),
                            ],
                          ),

                          // Center Freq
                          Column(
                            children: [
                              Text(
                                _isFm ? _currentStation.toStringAsFixed(1) : _currentStation.toInt().toString(),
                                style: const TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.w200), // Shrunk slightly to fit pills
                              ),
                              Text(
                                _isFm ? "MHz" : "kHz",
                                style: TextStyle(color: _isFm ? neonCyan : deepBlue, fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          
                          // Bottom Track Info
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.03),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.music_note, color: _isFm ? neonCyan : deepBlue, size: 16),
                                const SizedBox(width: 8),
                                const Expanded(
                                  child: Text(
                                    "RDS: Station ID • Playing Track Info...",
                                    style: TextStyle(color: Colors.white70, fontSize: 11),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),


                  // 3. RIGHT: Tuning & Saving (Hovering Circle Controls)
                  Container(
                    width: 70,
                    margin: const EdgeInsets.only(left: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildControlCircle(
                          Icons.add,
                          _savePreset,
                          _isFm ? neonCyan : deepBlue,
                        ),
                        const SizedBox(height: 12),
                        _buildControlCircle(
                          Icons.arrow_upward,
                          _tuneUp,
                          Colors.white,
                        ),
                        const SizedBox(height: 12),
                        _buildControlCircle(
                          Icons.arrow_downward,
                          _tuneDown,
                          Colors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // --- BOTTOM: Presets Row ---
            SizedBox(
              height: 45,
              child: Row(
                children: [
                  const Text(
                    "PRESETS",
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _isFm ? _fmPresets.length : _amPresets.length,
                      itemBuilder: (context, index) {
                        final preset = _isFm
                            ? _fmPresets[index]
                            : _amPresets[index];
                        final isSelected = _isFm
                            ? preset == _currentStation
                            : preset.toDouble() == _currentStation;

                        return GestureDetector(
                          onTap: () {
                            setState(() => _currentStation = preset.toDouble());
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? (_isFm ? neonCyan : deepBlue).withValues(
                                      alpha: 0.2,
                                    )
                                  : Colors.black,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isSelected
                                    ? (_isFm ? neonCyan : deepBlue)
                                    : Colors.white.withValues(alpha: 0.1),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.4),
                                  blurRadius: 4,
                                  offset: const Offset(2, 3),
                                ),
                              ],
                            ),
                            child: Text(
                              _isFm
                                  ? preset.toStringAsFixed(1)
                                  : preset.toString(),
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white70,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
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
          ],
        ),
      ),
    );
  }

  // Helper for FM/AM selector circles
  Widget _buildModeCircle(
    String label,
    bool isActive,
    VoidCallback onTap,
    Color activeColor,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? activeColor.withValues(alpha: 0.2) : Colors.black,
          shape: BoxShape.circle,
          border: Border.all(
            color: isActive ? activeColor : Colors.white.withValues(alpha: 0.1),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 6,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? activeColor : Colors.white60,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  // Helper for tuning and adding presets
  Widget _buildControlCircle(
    IconData icon,
    VoidCallback onTap,
    Color glowColor,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 6,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Icon(icon, color: glowColor, size: 24),
      ),
    );
  }
}

  Widget _buildIndicatorPill(String label, bool isActive, Color activeColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: isActive ? activeColor.withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: isActive ? activeColor : Colors.white24, width: 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? activeColor : Colors.white24, 
            fontSize: 9, 
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
