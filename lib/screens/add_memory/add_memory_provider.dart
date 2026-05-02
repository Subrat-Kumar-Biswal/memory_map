import 'dart:io';
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:memory_map/models/mood_model.dart';
import 'package:memory_map/services/location_service.dart';
import 'package:memory_map/models/location_model.dart';

class AddMemoryProvider extends ChangeNotifier {
  final Record _audioRecorder = Record();
  final LocationService _locationService = LocationService();

  // Form data
  String _title = '';
  String _story = '';
  int? _selectedMoodIndex;
  List<File> _selectedImages = [];
  bool _isRecording = false;
  String? _audioPath;
  LocationModel? _selectedLocation;
  DateTime _selectedDate = DateTime.now();
  List<String> _tags = [];
  bool _isSaving = false;

  // Getters
  String get title => _title;
  String get story => _story;
  int? get selectedMoodIndex => _selectedMoodIndex;
  MoodModel? get selectedMood =>
      _selectedMoodIndex != null ? MoodModel.moods[_selectedMoodIndex!] : null;
  List<File> get selectedImages => _selectedImages;
  bool get isRecording => _isRecording;
  String? get audioPath => _audioPath;
  LocationModel? get selectedLocation => _selectedLocation;
  DateTime get selectedDate => _selectedDate;
  List<String> get tags => _tags;
  bool get isSaving => _isSaving;
  bool get isValid => _title.isNotEmpty && _selectedMoodIndex != null;

  // Setters
  void setTitle(String val) { _title = val; notifyListeners(); }
  void setStory(String val) { _story = val; notifyListeners(); }

  void setMood(int index) {
    _selectedMoodIndex = index;
    notifyListeners();
  }

  void setDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void addImage(File image) {
    _selectedImages.add(image);
    notifyListeners();
  }

  void removeImage(File image) {
    _selectedImages.remove(image);
    notifyListeners();
  }

  void addTag(String tag) {
    if (!_tags.contains(tag)) {
      _tags.add(tag);
      notifyListeners();
    }
  }

  void removeTag(String tag) {
    _tags.remove(tag);
    notifyListeners();
  }

  /// Toggle audio recording
  Future<void> toggleRecording() async {
    if (!_isRecording) {
      if (await _audioRecorder.hasPermission()) {
        final dir = await getTemporaryDirectory();
        final path = '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.aac';
        await _audioRecorder.start(path: path);
        _isRecording = true;
        notifyListeners();
      }
    } else {
      final path = await _audioRecorder.stop();
      _audioPath = path;
      _isRecording = false;
      notifyListeners();
    }
  }

  /// Delete recorded audio
  void deleteRecording() {
    if (_audioPath != null) {
      try { File(_audioPath!).deleteSync(); } catch (_) {}
      _audioPath = null;
      notifyListeners();
    }
  }

  /// Get current location
  Future<void> getCurrentLocation() async {
    _selectedLocation = await _locationService.getCurrentLocation();
    notifyListeners();
  }

  /// Set location manually
  void setLocation(LocationModel location) {
    _selectedLocation = location;
    notifyListeners();
  }

  /// Search for a place
  Future<List<LocationModel>> searchPlace(String query) async {
    return await _locationService.searchPlaces(query);
  }

  /// Set saving state
  void setSaving(bool value) {
    _isSaving = value;
    notifyListeners();
  }

  /// Reset form
  void resetForm() {
    _title = '';
    _story = '';
    _selectedMoodIndex = null;
    _selectedImages = [];
    _isRecording = false;
    _audioPath = null;
    _selectedLocation = null;
    _selectedDate = DateTime.now();
    _tags = [];
    _isSaving = false;
    notifyListeners();
  }

  /// Get voice note file
  File? get voiceNoteFile => _audioPath != null ? File(_audioPath!) : null;

  @override
  void dispose() {
    _audioRecorder.dispose();
    super.dispose();
  }
}
