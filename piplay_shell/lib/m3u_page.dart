import 'package:flutter/material.dart';
import 'show_details_page.dart'; 

class M3UPage extends StatefulWidget {
  final Function(Widget, String) onNavigate;
  
  const M3UPage({super.key, required this.onNavigate});

  @override
  State<M3UPage> createState() => _M3UPageState();
}

class _M3UPageState extends State<M3UPage> {
  // Navigation State
  String _selectedSection = "LIVE TV";
  String _selectedMyListSubSection = "ALL MY LIST";
  String _activeFilter = "ALL";
  String _activeSort = "DEFAULT";
  int _selectedChannel = 0;
  
  // Tracks which grid tile is currently pressed for physical feedback
  int? _activePressedGridIndex; 

  final List<String> _sidebarItems = [
    "MOVIES", "TV SHOWS", "LIVE TV", "SPORTS VOD", "TV GUIDE", "MY LIST", "SEARCH"
  ];

  final List<String> _myListSections = [
    "ALL MY LIST", "MY MOVIES", "MY TV SHOWS", "MY CHANNELS", "MY GUIDE", "LAST EPISODES", "MY SPORT EVENTS"
  ];

  // Specific requested filters for Live TV
  final List<String> _liveTvFilters = [
    "ALL", "US", "CANADA", "US LOCAL", "DOCUMENTARY", "MUSIC", "NEWS", "SPORTS LIVE NOW", "SPORTS", "MAINSTREAM SPORTS NETWORKS", "UK", "MEXICO"
  ];

  final List<String> _sortOptions = ["DEFAULT", "A-Z", "Z-A", "MOST RECENT"];

  // Mock channels for the guide
  final List<Map<String, dynamic>> _channels = [
    {"name": "Action Movies", "current": "The Matrix", "next": "John Wick • 4:00 PM"},
    {"name": "Live News", "current": "Global Morning Report", "next": "Financial Hour • 3:30 PM"},
    {"name": "Comedy Central", "current": "Stand Up Special", "next": "Sitcom Reruns • 4:00 PM"},
    {"name": "Sports 1", "current": "Live Football: Team A vs Team B", "next": "Post Game Analysis • 5:00 PM"},
  ];

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Row(
        children: [
          // 1. LEFT SIDEBAR
          Container(
            width: 130,
            decoration: BoxDecoration(
              border: Border(right: BorderSide(color: Colors.white.withValues(alpha: 0.1))),
            ),
            child: ListView.builder(
              itemCount: _sidebarItems.length,
              itemBuilder: (context, index) {
                final item = _sidebarItems[index];
                final isSelected = item == _selectedSection;

                return GestureDetector(
                  onTap: () => setState(() => _selectedSection = item),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                    color: isSelected ? neonCyan.withValues(alpha: 0.15) : Colors.transparent,
                    child: Text(
                      item,
                      style: TextStyle(
                        color: isSelected ? neonCyan : Colors.white60,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // 2. RIGHT SIDE: Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: _buildMainContent(neonCyan),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(Color neonCyan) {
    switch (_selectedSection) {
      case "MOVIES":
      case "TV SHOWS":
      case "SPORTS VOD":
      case "LIVE TV":
        return _buildGridWithDropdowns(_selectedSection, neonCyan);
      case "MY LIST":
        return _buildMyListSection(neonCyan);
      case "TV GUIDE":
        return _buildTVGuideLayout(neonCyan);
      default:
        return const Center(child: Text("Section under development", style: TextStyle(color: Colors.white38)));
    }
  }

  // Grid Layout with Dropdowns & 5-across depressing tiles
  Widget _buildGridWithDropdowns(String title, Color neonCyan) {
    bool isLiveTv = title == "LIVE TV";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            Row(
              children: [
                _buildDropdownMenu(Icons.sort, _activeSort, _sortOptions, (val) {
                  setState(() => _activeSort = val!);
                }),
                const SizedBox(width: 8),
                
                _buildDropdownMenu(
                  Icons.filter_alt, 
                  _activeFilter, 
                  isLiveTv ? _liveTvFilters : ["ALL", "ACTION", "COMEDY", "DRAMA", "SCI-FI"], 
                  (val) {
                    setState(() => _activeFilter = val!);
                  }
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            itemCount: 15,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5, 
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: isLiveTv ? 1.4 : 0.68, 
            ),
            itemBuilder: (context, index) {
              final bool isPressed = _activePressedGridIndex == index;

              return GestureDetector(
                onTapDown: (_) => setState(() => _activePressedGridIndex = index),
                onTapCancel: () => setState(() => _activePressedGridIndex = null),
                onTapUp: (_) {
                  setState(() => _activePressedGridIndex = null);
                  if (title == "TV SHOWS") {
                    widget.onNavigate(
                      const ShowDetailsPage(showTitle: "Cyber Matrix"), 
                      "TV Shows"
                    );
                  }
                },
                child: AnimatedScale(
                  scale: isPressed ? 0.94 : 1.0, 
                  duration: const Duration(milliseconds: 100),
                  curve: Curves.easeOut,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    curve: Curves.easeOut,
                    decoration: BoxDecoration(
                      color: isPressed ? Colors.black.withValues(alpha: 0.6) : Colors.black.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isPressed 
                            ? neonCyan.withValues(alpha: 0.6) 
                            : Colors.white.withValues(alpha: 0.1),
                        width: isPressed ? 1.5 : 1.0,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.7),
                          blurRadius: isPressed ? 3 : 10, 
                          spreadRadius: 1,
                          offset: isPressed ? const Offset(1, 1) : const Offset(4, 6), 
                        ),
                      ],
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            isLiveTv ? Icons.tv : Icons.movie, 
                            color: isPressed ? neonCyan : Colors.white38, 
                            size: isLiveTv ? 28 : 40
                          ),
                          const SizedBox(height: 8),
                          Text(
                            isLiveTv ? "Channel ${index + 1}" : "Poster ${index + 1}",
                            style: TextStyle(
                              color: isPressed ? neonCyan : Colors.white70, 
                              fontSize: 10, 
                              fontWeight: FontWeight.bold
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // TV Guide with Top Video Preview Window
  Widget _buildTVGuideLayout(Color neonCyan, {bool hasFilter = false}) {
    return Column(
      children: [
        if (hasFilter) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("MY GUIDE", style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
              _buildDropdownMenu(Icons.filter_alt, _activeFilter, ["ALL", "FAVORITES", "SPORTS", "MOVIES"], (val) {
                setState(() => _activeFilter = val!);
              }),
            ],
          ),
          const SizedBox(height: 8),
        ],
        Container(
          height: 140,
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          ),
          child: Stack(
            children: [
              Center(child: Icon(Icons.play_circle_fill, color: neonCyan.withValues(alpha: 0.3), size: 48)),
              Positioned(
                bottom: 12,
                left: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_channels[_selectedChannel]['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text("NOW PLAYING: ${_channels[_selectedChannel]['current']}", style: TextStyle(color: neonCyan, fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: ListView.builder(
              itemCount: _channels.length,
              itemBuilder: (context, index) {
                final channel = _channels[index];
                final isSelected = index == _selectedChannel;

                return GestureDetector(
                  onTap: () => setState(() => _selectedChannel = index),
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
                      color: isSelected ? neonCyan.withValues(alpha: 0.1) : Colors.transparent,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 120,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(border: Border(right: BorderSide(color: Colors.white.withValues(alpha: 0.05)))),
                          child: Text(channel['name'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(channel['current'], style: TextStyle(color: isSelected ? neonCyan : Colors.white, fontSize: 11)),
                                Text("Next: ${channel['next']}", style: const TextStyle(color: Colors.white38, fontSize: 9)),
                              ],
                            ),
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
      ],
    );
  }

  // Custom Hub for the "MY LIST" Sidebar item
  Widget _buildMyListSection(Color neonCyan) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("MY LIST", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        
        SizedBox(
          height: 32,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _myListSections.length,
            itemBuilder: (context, index) {
              final sub = _myListSections[index];
              final isSelected = sub == _selectedMyListSubSection;
              return GestureDetector(
                onTap: () => setState(() => _selectedMyListSubSection = sub),
                child: Container(
                  margin: const EdgeInsets.only(right: 6),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? neonCyan.withValues(alpha: 0.15) : Colors.white.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: isSelected ? neonCyan : Colors.white10),
                  ),
                  child: Text(sub, style: TextStyle(color: isSelected ? neonCyan : Colors.white70, fontSize: 9, fontWeight: FontWeight.bold)),
                ),
              );
            },
          ),
        ),
        
        const SizedBox(height: 12),
        
        Expanded(
          child: _buildSubListContent(neonCyan),
        ),
      ],
    );
  }

  Widget _buildSubListContent(Color neonCyan) {
    switch (_selectedMyListSubSection) {
      case "MY GUIDE":
        return _buildTVGuideLayout(neonCyan, hasFilter: true);
      case "LAST EPISODES":
        return _buildLastEpisodesListView(neonCyan);
      default:
        return _buildSubListGridView(_selectedMyListSubSection, neonCyan);
    }
  }

  // Grid for My Movies, My TV Shows, My Channels, and My Sports Events
  Widget _buildSubListGridView(String title, Color neonCyan) {
    return GridView.builder(
      itemCount: 10,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5, 
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: (title == "MY CHANNELS") ? 1.4 : 0.68, 
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 6,
                offset: const Offset(2, 3), 
              ),
            ],
          ),
          child: Center(
            child: Text(
              "$title\nItem ${index + 1}",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 10),
            ),
          ),
        );
      },
    );
  }

  // List view with thumbnails for "Last Episodes"
  Widget _buildLastEpisodesListView(Color neonCyan) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 4, offset: const Offset(1, 2)),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 90,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                ),
                child: const Center(
                  child: Icon(Icons.play_circle_outline, color: Colors.white38, size: 24),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Show Name • Episode ${index + 1}",
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      "This is a quick summary generated for the list view to describe what happened in this recent episode.",
                      style: TextStyle(color: Colors.white60, fontSize: 10, height: 1.3),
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
    );
  }

  // Dropdown Component
  Widget _buildDropdownMenu(IconData icon, String currentVal, List<String> options, ValueChanged<String?> onChanged) {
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
          value: currentVal,
          icon: Icon(Icons.arrow_drop_down, color: Colors.white70, size: 16),
          dropdownColor: Colors.black.withValues(alpha: 0.9), 
          style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold),
          onChanged: onChanged,
          items: options.map<DropdownMenuItem<String>>((String value) {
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
