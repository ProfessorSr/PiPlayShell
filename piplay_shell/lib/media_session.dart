import 'package:flutter/foundation.dart';

enum MediaSource {
  none,
  youtube,
  youtubeMusic,
  netflix,
  hulu,
  disney,
  spotify,
  appleMusic,
  vlc,
  m3u,
  unknown,
}

class MediaSession extends ChangeNotifier {
  static final MediaSession _instance = MediaSession._internal();
  factory MediaSession() => _instance;
  MediaSession._internal();

  MediaSource _activeSource = MediaSource.none;
  bool _isPlaying = false;
  String _title = "";
  String? _sourceId;

  double _position = 0.0;
  double _duration = 1.0;

  MediaSource get activeSource => _activeSource;
  bool get isPlaying => _isPlaying;
  String get title => _title;
  String? get sourceId => _sourceId;
  double get position => _position;
  double get duration => _duration;

  void setActiveSource(
    MediaSource source, {
    String? title,
    String? sourceId,
  }) {
    _activeSource = source;
    _title = title ?? "";
    _sourceId = sourceId;
    notifyListeners();
  }

  void play() {
    _isPlaying = true;
    notifyListeners();
  }

  void pause() {
    _isPlaying = false;
    notifyListeners();
  }

  void togglePlay() {
    _isPlaying = !_isPlaying;
    notifyListeners();
  }

  void seek(double value) {
    _position = value.clamp(0.0, _duration);
    notifyListeners();
  }

  void setDuration(double value) {
    _duration = value <= 0 ? 1.0 : value;
    if (_position > _duration) {
      _position = _duration;
    }
    notifyListeners();
  }

  void updatePosition(double value) {
    _position = value.clamp(0.0, _duration);
    notifyListeners();
  }

  void clear() {
    _activeSource = MediaSource.none;
    _isPlaying = false;
    _title = "";
    _sourceId = null;
    _position = 0.0;
    _duration = 1.0;
    notifyListeners();
  }
}