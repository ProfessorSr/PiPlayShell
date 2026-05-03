import 'package:flutter/material.dart';
// ignore: avoid_web_libraries_in_flutter
import 'dart:ui_web' as ui;
// New import
import 'package:web/web.dart' as web; // New import instead of dart:html

class BrowserPage extends StatefulWidget {
  const BrowserPage({super.key});

  @override
  State<BrowserPage> createState() => _BrowserPageState();
}

class _BrowserPageState extends State<BrowserPage> {
  final TextEditingController _urlController = TextEditingController(
    text: "https://google.com",
  );
  String _currentIframeUrl = "https://google.com";

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  void _loadUrl() {
    String input = _urlController.text.trim();
    if (!input.startsWith('http://') && !input.startsWith('https://')) {
      input = 'https://$input';
    }

    // Re-register factory with package:web to force navigation
    ui.platformViewRegistry.registerViewFactory('browser-frame-$input', (
      int viewId,
    ) {
      final iframe =
          web.document.createElement('iframe') as web.HTMLIFrameElement;
      iframe.style.border = 'none';
      iframe.style.height = '100%';
      iframe.style.width = '100%';
      iframe.src = input;
      return iframe;
    });

    setState(() {
      _currentIframeUrl = input;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color neonCyan = Color(0xFF00F2FE);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          // 1. Browser Navigation Bar
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              border: Border(
                bottom: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.arrow_back, color: Colors.white38),
                const SizedBox(width: 12),
                const Icon(Icons.arrow_forward, color: Colors.white38),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(
                    Icons.refresh,
                    color: Colors.white70,
                    size: 20,
                  ),
                  onPressed: _loadUrl,
                ),
                const SizedBox(width: 12),

                // URL Input Field
                Expanded(
                  child: Container(
                    height: 38,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: TextField(
                      controller: _urlController,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        hintText: "Enter URL...",
                        hintStyle: TextStyle(color: Colors.white30),
                      ),
                      onSubmitted: (_) => _loadUrl(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: neonCyan.withValues(alpha: 0.2),
                    foregroundColor: neonCyan,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    side: const BorderSide(color: neonCyan),
                  ),
                  onPressed: _loadUrl,
                  child: const Text(
                    "GO",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          // 2. The Interactive Web View
          Expanded(
            child: Container(
              color: Colors.white,
              child: HtmlElementView(
                viewType: 'browser-frame-$_currentIframeUrl',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
