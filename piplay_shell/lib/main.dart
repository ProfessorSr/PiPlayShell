import 'package:flutter/material.dart';
import 'package:animations/animations.dart';

import 'package:piplay_shell/media_session.dart';

import 'top_bar.dart';
import 'bottom_bar.dart';
import 'main_content.dart';

void main() => runApp(const PiPlayApp());

class PiPlayApp extends StatefulWidget {
  const PiPlayApp({super.key});

  @override
  State<PiPlayApp> createState() => _PiPlayAppState();
}

class _PiPlayAppState extends State<PiPlayApp> {
  final MediaSession mediaSession = MediaSession();

  List<Widget> _moduleHistory = [];
  List<String> _titleHistory = [];

  bool _topBarOpen = false;
  bool _leftSidebarOpen = false;

  void _toggleLeftSidebar() {
    setState(() {
      _leftSidebarOpen = !_leftSidebarOpen;
    });
  }

  @override
  void initState() {
    super.initState();

    _moduleHistory.add(
      MainContent(onNavigate: changeModule),
    );

    _titleHistory.add("Dashboard");
  }

  Widget get currentModule => _moduleHistory.last;
  String get currentTitle => _titleHistory.last;

  void changeModule(Widget newModule, String newTitle) {
    setState(() {
      _moduleHistory.add(newModule);
      _titleHistory.add(newTitle);
    });

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() => _topBarOpen = false);
      }
    });
  }

  void goBack() {
    if (_moduleHistory.length > 1) {
      setState(() {
        _moduleHistory.removeLast();
        _titleHistory.removeLast();
        _topBarOpen = false;
      });
    }
  }

  void goHome() {
    if (_moduleHistory.length > 1) {
      setState(() {
        _moduleHistory = [_moduleHistory.first];
        _titleHistory = [_titleHistory.first];
        _topBarOpen = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isSubPage = _moduleHistory.length > 1;
    const double topBarHeight = 80.0;
    const double leftSidebarWidth = 300.0;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
  decoration: const BoxDecoration(
    image: DecorationImage(
      image: AssetImage("assets/background.png"),
      fit: BoxFit.cover,
    ),
  ),
  child: Row(
    children: [
      // LEFT SIDEBAR
      AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: _leftSidebarOpen ? leftSidebarWidth : 0,
        color: Colors.black.withValues(alpha: 0.85),
        child: _leftSidebarOpen ? _buildLeftSidebar() : null,
      ),

      // MAIN AREA
      Expanded(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  // TOP DRAWER
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    top: (_topBarOpen && isSubPage) ? 0 : -topBarHeight,
                    left: 0,
                    right: 0,
                    height: topBarHeight,
                    child: _buildTopTabBar(),
                  ),

                  // MAIN CONTENT
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    top: (_topBarOpen && isSubPage) ? topBarHeight : 0,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Column(
                      children: [
                        TopBar(
                          onNavigate: changeModule,
                          onBack: goBack,
                          onHome: goHome,
                          title: currentTitle,
                          isRoot: !isSubPage,
                        ),
                        Expanded(
                          child: PageTransitionSwitcher(
                            duration: const Duration(milliseconds: 300),
                            layoutBuilder: (entries) =>
                                Stack(children: entries),
                            transitionBuilder: (child, animation, secondary) {
                              return SharedAxisTransition(
                                animation: animation,
                                secondaryAnimation: secondary,
                                transitionType:
                                    SharedAxisTransitionType.scaled,
                                fillColor: Colors.transparent,
                                child: child,
                              );
                            },
                            child: Material(
                              key: ValueKey(currentTitle),
                              color: Colors.transparent,
                              child: currentModule,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // TOP HANDLE
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    top: isSubPage
                        ? (_topBarOpen ? topBarHeight : 0)
                        : -30,
                    left: 500,
                    child: GestureDetector(
                      onTap: () {
                        if (isSubPage) {
                          setState(() => _topBarOpen = !_topBarOpen);
                        }
                      },
                      child: Container(
                        width: 40,
                        height: 24,
                        decoration: const BoxDecoration(
                          color: Colors.transparent,
                        ),
                        child: Icon(
                          _topBarOpen
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            BottomBar(onNavigate: changeModule),
          ],
        ),
      ),
    ],
  ),
),
      ),
    );
  }

  Widget _buildLeftSidebar() {
    return const Center(
      child: Text(
        "Google Maps / Waydroid SLOT",
        style: TextStyle(color: Colors.white38),
      ),
    );
  }

  Widget _buildTopTabBar() {
    return Container(
      color: Colors.grey,
      child: const Center(
        child: Text(
          "Top Drawer Placeholder",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}