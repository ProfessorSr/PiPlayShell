import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  // Hardcoded API Key for testing - replace with your own for production
  // ignore: unused_field
  final String _apiKey = "8bc78c772c72b2fe8e974e1470557cc6";
  final String _city = "Phoenix";

  bool _isLoading = true;
  String _temp = "--";
  String _desc = "Fetching data...";
  String _humidity = "--";
  String _wind = "--";
  List<Map<String, dynamic>> _forecast = [];

  @override
  void initState() {
    super.initState();
    _fetchWeatherData();
  }

  Future<void> _fetchWeatherData() async {
    final currentUrl = Uri.parse('https://openweathermap.org');
    final forecastUrl = Uri.parse('https://openweathermap.org');

    try {
      final currentResponse = await http.get(currentUrl);
      final forecastResponse = await http.get(forecastUrl);

      if (currentResponse.statusCode == 200 &&
          forecastResponse.statusCode == 200) {
        final currentData = json.decode(currentResponse.body);
        final forecastData = json.decode(forecastResponse.body);

        setState(() {
          _temp = currentData['main']['temp'].toInt().toString();
          _desc = currentData['weather'][0]['description'];
          _humidity = "${currentData['main']['humidity']}%";
          _wind = "${currentData['wind']['speed'].toInt()} MPH";

          // Parse 5-day forecast (OpenWeather gives data in 3-hour increments,
          // index 0, 8, 16, 24, 32 represent roughly 24-hour steps)
          _forecast = [];
          for (int i = 0; i < forecastData['list'].length; i += 8) {
            final dayData = forecastData['list'][i];
            final dateTime = DateTime.fromMillisecondsSinceEpoch(
              dayData['dt'] * 1000,
            );

            _forecast.add({
              "day": _getDayAbbreviation(dateTime.weekday),
              "temp": "${dayData['main']['temp'].toInt()}°",
              "icon": _getWeatherIcon(dayData['weather'][0]['main']),
              "color": Colors.white70,
            });
          }
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _desc = "Failed to load weather.";
        _isLoading = false;
      });
    }
  }

  String _getDayAbbreviation(int weekday) {
    switch (weekday) {
      case 1:
        return "MON";
      case 2:
        return "TUE";
      case 3:
        return "WED";
      case 4:
        return "THU";
      case 5:
        return "FRI";
      case 6:
        return "SAT";
      case 7:
        return "SUN";
      default:
        return "";
    }
  }

  IconData _getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny;
      case 'clouds':
        return Icons.wb_cloudy;
      case 'rain':
        return Icons.opacity;
      case 'snow':
        return Icons.ac_unit;
      default:
        return Icons.cloud;
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);
    const Color deepBlue = Color(0xFF0274FF);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: neonCyan))
          : Row(
              children: [
                // 1. LEFT SIDE: Big Current Weather Readout
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "CURRENT WEATHER",
                          style: TextStyle(
                            color: neonCyan,
                            fontSize: 12,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _city,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _temp,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 110,
                                fontWeight: FontWeight.bold,
                                height: 1.0,
                              ),
                            ),
                            const Text(
                              "°",
                              style: TextStyle(
                                color: neonCyan,
                                fontSize: 60,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          _desc.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            _buildMiniMetric(Icons.air, _wind),
                            const SizedBox(width: 24),
                            _buildMiniMetric(Icons.water_drop, _humidity),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // 2. RIGHT SIDE: 5-Day Forecast Grid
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
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "5-DAY FORECAST",
                          style: TextStyle(
                            color: neonCyan,
                            fontSize: 12,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _forecast.length,
                            itemBuilder: (context, index) {
                              final dayData = _forecast[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.02),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.white10),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      dayData['day'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          dayData['icon'],
                                          color: dayData['color'],
                                          size: 20,
                                        ),
                                        const SizedBox(width: 20),
                                        Text(
                                          dayData['temp'],
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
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
                ),
              ],
            ),
    );
  }

  Widget _buildMiniMetric(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.white38, size: 16),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}
