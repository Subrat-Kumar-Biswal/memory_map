import 'dart:io';
import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';

class AudioService {
  final Record _recorder = Record();
  final AudioPlayer _player = AudioPlayer();

  bool _isRecording = false;
  bool _isPlaying = false;
  String? _currentRecordingPath;
  Duration _currentPosition = Duration.zero;
  Duration _totalDuration = Duration.zero;

  // Getters
  bool get isRecording => _isRecording;
  bool get isPlaying => _isPlaying;
  String? get currentRecordingPath => _currentRecordingPath;
  Duration get currentPosition => _currentPosition;
  Duration get totalDuration => _totalDuration;

  /// Stream of playback position
  Stream<Duration> get positionStream => _player.onPositionChanged;

  /// Stream of playback duration
  Stream<Duration> get durationStream => _player.onDurationChanged;

  /// Stream of player state
  Stream<PlayerState> get playerStateStream => _player.onPlayerStateChanged;

  // ═══════════════════════════════════════════════════════════════
  //  RECORDING
  // ═══════════════════════════════════════════════════════════════

  /// Check if mic permission is granted
  Future<bool> hasPermission() async {
    return await _recorder.hasPermission();
  }

  /// Start recording
  Future<bool> startRecording() async {
    if (!await _recorder.hasPermission()) return false;

    try {
      final dir = await getTemporaryDirectory();
      _currentRecordingPath =
          '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.aac';

      await _recorder.start(path: _currentRecordingPath);
      _isRecording = true;
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Stop recording and return the file path
  Future<String?> stopRecording() async {
    try {
      final path = await _recorder.stop();
      _isRecording = false;
      _currentRecordingPath = path;
      return path;
    } catch (e) {
      _isRecording = false;
      return null;
    }
  }

  /// Cancel recording
  Future<void> cancelRecording() async {
    await _recorder.stop();
    _isRecording = false;
    if (_currentRecordingPath != null) {
      try {
        File(_currentRecordingPath!).deleteSync();
      } catch (_) {}
    }
    _currentRecordingPath = null;
  }

  // ═══════════════════════════════════════════════════════════════
  //  PLAYBACK
  // ═══════════════════════════════════════════════════════════════

  /// Play a local audio file
  Future<void> playLocal(String filePath) async {
    await _player.play(DeviceFileSource(filePath));
    _isPlaying = true;
  }

  /// Play a network audio file
  Future<void> playNetwork(String url) async {
    await _player.play(UrlSource(url));
    _isPlaying = true;
  }

  /// Pause playback
  Future<void> pause() async {
    await _player.pause();
    _isPlaying = false;
  }

  /// Resume playback
  Future<void> resume() async {
    await _player.resume();
    _isPlaying = true;
  }

  /// Stop playback
  Future<void> stop() async {
    await _player.stop();
    _isPlaying = false;
    _currentPosition = Duration.zero;
  }

  /// Seek to position
  Future<void> seekTo(Duration position) async {
    await _player.seek(position);
  }

  /// Get duration of audio file
  Future<Duration?> getDuration(String path) async {
    await _player.setSource(DeviceFileSource(path));
    return await _player.getDuration();
  }

  // ═══════════════════════════════════════════════════════════════
  //  CLEANUP
  // ═══════════════════════════════════════════════════════════════

  /// Delete a voice note file
  Future<void> deleteFile(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
    } catch (_) {}
  }

  /// Dispose resources
  void dispose() {
    _recorder.dispose();
    _player.dispose();
  }
}
