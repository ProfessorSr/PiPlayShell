import 'package:flutter/material.dart';
import 'package:piplay_shell/media_session.dart';
import 'package:piplay_shell/m3u_page.dart';

class BottomBar extends StatefulWidget {
  final Function(Widget, String) onNavigate;

  const BottomBar({super.key, required this.onNavigate});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  final MediaSession media = MediaSession();

  String _activeApp = "none";

  final List<Map<String, dynamic>> apps = const [
    {"name": "YouTube Music", "icon": Icons.play_circle_filled, "id": "yt_music"},
    {"name": "YouTube", "icon": Icons.video_library, "id": "youtube"},
    {"name": "Disney+", "icon": Icons.movie, "id": "disney"},
    {"name": "Paramount+", "icon": Icons.star, "id": "paramount"},
    {"name": "Pluto TV", "icon": Icons.tv, "id": "pluto"},
    {"name": "Peacock", "icon": Icons.animation, "id": "peacock"},
    {"name": "Max", "icon": Icons.brightness_high, "id": "max"},
    {"name": "Starz", "icon": Icons.stars, "id": "starz"},
    {"name": "Netflix", "icon": Icons.videocam, "id": "netflix"},
    {"name": "Hulu", "icon": Icons.play_circle_outline, "id": "hulu"},
    {"name": "Flixtor", "icon": Icons.local_movies, "id": "flixtor"},
    {"name": "M3U Player", "icon": Icons.playlist_play, "id": "m3u"},
    {"name": "Spotify", "icon": Icons.music_note, "id": "spotify"},
    {"name": "Apple Music", "icon": Icons.apple, "id": "apple_music"},
  ];

  void _launchApp(String id, String name) {
    setState(() => _activeApp = id);

    switch (id) {
      case "m3u":
        widget.onNavigate(
          M3UPage(onNavigate: widget.onNavigate),
          "M3U Player",
        );
        break;

      case "flixtor":
        widget.onNavigate(
          const WebViewPlaceholder(url: "https://flixtor.to"),
          "Flixtor",
        );
        break;

      default:
        debugPrint("Launching external app: $id");
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: media,
      builder: (context, _) {
        return Container(
          height: 60,
          width: double.infinity,
          color: Colors.black.withValues(alpha: 0.95),
          child: Column(
            children: [
              // Seek Bar
              SizedBox(
                height: 4,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 6,
                    ),
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 12,
                    ),
                    activeTrackColor: const Color(0xFF00F2FE),
                    inactiveTrackColor:
                        Colors.white.withValues(alpha: 0.15),
                    thumbColor: const Color(0xFF00F2FE),
                    overlayColor: const Color(0xFF00F2FE)
                        .withValues(alpha: 0.20),
                  ),
                  child: Slider(
                    value: media.position.clamp(
                      0.0,
                      media.duration,
                    ),
                    min: 0.0,
                    max: media.duration <= 0 ? 1.0 : media.duration,
                    onChanged: media.seek,
                  ),
                ),
              ),

              // Main Controls
              Expanded(
                child: Row(
                  children: [
                    const SizedBox(width: 8),

                    PopupMenuButton<Map<String, dynamic>>(
                      icon: const Icon(
                        Icons.menu,
                        color: Colors.white,
                      ),
                      color: Colors.black.withValues(alpha: 0.95),
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      onSelected: (app) =>
                          _launchApp(app["id"], app["name"]),
                      itemBuilder: (context) => apps.map((app) {
                        final isActive = _activeApp == app["id"];

                        return PopupMenuItem<Map<String, dynamic>>(
                          value: app,
                          child: Row(
                            children: [
                              Icon(
                                app["icon"],
                                color: isActive
                                    ? const Color(0xFF00F2FE)
                                    : Colors.white70,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                app["name"],
                                style: TextStyle(
                                  color: isActive
                                      ? const Color(0xFF00F2FE)
                                      : Colors.white,
                                  fontWeight: isActive
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        media.title.isNotEmpty
                            ? media.title
                            : "Now Playing",
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    IconButton(
                      icon: const Icon(
                        Icons.skip_previous,
                        color: Colors.white,
                      ),
                      onPressed: () {},
                    ),

                    IconButton(
                      icon: Icon(
                        media.isPlaying
                            ? Icons.pause
                            : Icons.play_arrow,
                        color: Colors.white,
                      ),
                      onPressed: media.isPlaying
                          ? media.pause
                          : media.play,
                    ),

                    IconButton(
                      icon: const Icon(
                        Icons.skip_next,
                        color: Colors.white,
                      ),
                      onPressed: () {},
                    ),

                    const SizedBox(width: 8),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class WebViewPlaceholder extends StatelessWidget {
  final String url;

  const WebViewPlaceholder({
    super.key,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "OPENING: $url",
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}