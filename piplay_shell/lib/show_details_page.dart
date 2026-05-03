import 'package:flutter/material.dart';

class ShowDetailsPage extends StatefulWidget {
  final String showTitle;
  const ShowDetailsPage({super.key, required this.showTitle});

  @override
  State<ShowDetailsPage> createState() => _ShowDetailsPageState();
}

class _ShowDetailsPageState extends State<ShowDetailsPage> {
  String _selectedSeason = "SEASON 1";

  final List<String> _seasons = ["SEASON 1", "SEASON 2", "SEASON 3"];

  // Mock Episode Data mapping Hulu's structure
  final Map<String, List<Map<String, String>>> _episodes = {
    "SEASON 1": [
      {"num": "E1", "title": "Pilot", "duration": "42 min", "desc": "The team forms and takes on their first major obstacle in the city."},
      {"num": "E2", "title": "The Breakdown", "duration": "44 min", "desc": "A sudden mechanical failure forces the team to improvise under heavy pressure."},
      {"num": "E3", "title": "Redlining", "duration": "41 min", "desc": "Tensions rise as resources dwindle and the deadline approaches rapidly."},
    ],
    "SEASON 2": [
      {"num": "E1", "title": "New Horizons", "duration": "45 min", "desc": "Picking up where the season one finale left off, a new threat arrives."},
    ],
    "SEASON 3": [
      {"num": "E1", "title": "The Final Run", "duration": "48 min", "desc": "The journey concludes in this action-packed season premiere."},
    ],
  };

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);
    const Color deepBlue = Color(0xFF0274FF);
    final currentEpisodes = _episodes[_selectedSeason] ?? [];

    return Scaffold(
      backgroundColor: Colors.transparent, // Background image shows through
      body: Row(
        children: [
          // 1. LEFT SIDE: Show Hero Banner & Metadata
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back Button
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white70),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(height: 8),
                  // Mock Poster / Hero Box
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.6),
                          blurRadius: 10,
                          offset: const Offset(4, 6),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(Icons.movie, color: Colors.white24, size: 48),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.showTitle.toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Sci-Fi • TV-MA • 3 Seasons",
                    style: TextStyle(color: neonCyan, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Expanded(
                    child: SingleChildScrollView(
                      child: Text(
                        "An immersive high-stakes thriller pushed across simulated environments to secure master frames on hard telemetry hardware.",
                        style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. RIGHT SIDE: Hulu-Style Episode Listing
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Season Dropdown Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSeasonDropdown(neonCyan),
                      Text(
                        "${currentEpisodes.length} EPISODES",
                        style: const TextStyle(color: Colors.white38, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Episode List
                  Expanded(
                    child: ListView.builder(
                      itemCount: currentEpisodes.length,
                      itemBuilder: (context, index) {
                        final ep = currentEpisodes[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 6,
                                offset: const Offset(2, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              // Mock Thumbnail
                              Container(
                                width: 80,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: deepBlue.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                                ),
                                child: const Center(
                                  child: Icon(Icons.play_circle_outline, color: Colors.white38, size: 24),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Episode Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "${ep['num']} • ${ep['title']}",
                                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                                        ),
                                        Text(
                                          ep['duration']!,
                                          style: const TextStyle(color: Colors.white38, fontSize: 10),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      ep['desc']!,
                                      style: const TextStyle(color: Colors.white60, fontSize: 10, height: 1.3),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeasonDropdown(Color neonCyan) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedSeason,
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white70, size: 16),
          dropdownColor: Colors.black.withValues(alpha: 0.9),
          style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() => _selectedSeason = newValue);
            }
          },
          items: _seasons.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ),
      ),
    );
  }
}
