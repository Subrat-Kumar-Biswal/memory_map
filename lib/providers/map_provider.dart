import 'package:flutter/material.dart';
import 'package:memory_map/models/memory_model.dart';
import 'package:memory_map/services/api_service.dart';

class MapProvider extends ChangeNotifier {
  List<MemoryModel> _mapPins = [];
  String _selectedMoodFilter = 'All';
  bool _isLoading = false;
  MemoryModel? _previewMemory;

  List<MemoryModel> get mapPins => _mapPins;
  String get selectedMoodFilter => _selectedMoodFilter;
  bool get isLoading => _isLoading;
  MemoryModel? get previewMemory => _previewMemory;

  /// Load map pins from the backend (lightweight)
  Future<void> loadMapPins({String? mood}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final res = await ApiService.getMapPins(mood: mood);
      _mapPins = (res['data'] as List)
          .map((json) => MemoryModel.fromJson(json))
          .toList();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Set mood filter and reload
  Future<void> setMoodFilter(String mood) async {
    _selectedMoodFilter = mood;
    notifyListeners();
    await loadMapPins(mood: mood == 'All' ? null : mood);
  }

  /// Set preview memory (tapped pin)
  void setPreviewMemory(MemoryModel? memory) {
    _previewMemory = memory;
    notifyListeners();
  }

  /// Clear preview
  void clearPreview() {
    _previewMemory = null;
    notifyListeners();
  }
}
