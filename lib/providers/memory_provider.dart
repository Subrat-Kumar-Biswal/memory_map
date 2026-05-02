import 'dart:io';
import 'package:flutter/material.dart';
import 'package:memory_map/models/memory_model.dart';
import 'package:memory_map/services/api_service.dart';

class MemoryProvider extends ChangeNotifier {
  List<MemoryModel> _memories = [];
  MemoryModel? _selectedMemory;
  List<MemoryModel> _relatedMemories = [];
  bool _isLoading = false;
  String? _error;
  int _totalMemories = 0;
  int _currentPage = 1;
  bool _hasMore = true;

  List<MemoryModel> get memories => _memories;
  MemoryModel? get selectedMemory => _selectedMemory;
  List<MemoryModel> get relatedMemories => _relatedMemories;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get totalMemories => _totalMemories;

  /// Load memories (first page)
  Future<void> loadMemories({String? mood, String? search}) async {
    _isLoading = true;
    _error = null;
    _currentPage = 1;
    notifyListeners();

    try {
      final res = await ApiService.getMemories(
        page: 1,
        mood: mood,
        search: search,
      );

      _memories = (res['data'] as List)
          .map((json) => MemoryModel.fromJson(json))
          .toList();
      _totalMemories = res['pagination']['total'] ?? 0;
      _hasMore = _currentPage < (res['pagination']['pages'] ?? 1);

      _isLoading = false;
      notifyListeners();
    } on ApiException catch (e) {
      _error = e.message;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load memories.';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load more (pagination)
  Future<void> loadMore() async {
    if (!_hasMore || _isLoading) return;

    _currentPage++;
    try {
      final res = await ApiService.getMemories(page: _currentPage);
      final newMemories = (res['data'] as List)
          .map((json) => MemoryModel.fromJson(json))
          .toList();
      _memories.addAll(newMemories);
      _hasMore = _currentPage < (res['pagination']['pages'] ?? 1);
      notifyListeners();
    } catch (_) {}
  }

  /// Create a new memory
  Future<bool> createMemory({
    required String title,
    String? story,
    required String mood,
    required String moodEmoji,
    required double latitude,
    required double longitude,
    String? address,
    String? placeName,
    DateTime? memoryDate,
    List<String>? tags,
    List<File>? imageFiles,
    File? voiceNoteFile,
    int? voiceDuration,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await ApiService.createMemory(
        title: title,
        story: story,
        mood: mood,
        moodEmoji: moodEmoji,
        latitude: latitude,
        longitude: longitude,
        address: address,
        placeName: placeName,
        memoryDate: memoryDate,
        tags: tags,
        imageFiles: imageFiles,
        voiceNoteFile: voiceNoteFile,
        voiceDuration: voiceDuration,
      );

      final newMemory = MemoryModel.fromJson(res['data']);
      _memories.insert(0, newMemory);
      _totalMemories++;

      _isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Failed to create memory.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Get a single memory and its related memories
  Future<void> selectMemory(String id) async {
    _isLoading = true;
    notifyListeners();

    try {
      final res = await ApiService.getMemory(id);
      _selectedMemory = MemoryModel.fromJson(res['data']);

      // Also load related
      try {
        final relRes = await ApiService.getRelatedMemories(id);
        _relatedMemories = (relRes['data'] as List)
            .map((json) => MemoryModel.fromJson(json))
            .toList();
      } catch (_) {
        _relatedMemories = [];
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Delete a memory
  Future<bool> deleteMemory(String id) async {
    try {
      await ApiService.deleteMemory(id);
      _memories.removeWhere((m) => m.id == id);
      _totalMemories--;
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Toggle favorite
  Future<void> toggleFavorite(String id) async {
    try {
      final res = await ApiService.toggleFavorite(id);
      final isFav = res['data']['isFavorite'] as bool;

      final idx = _memories.indexWhere((m) => m.id == id);
      if (idx != -1) {
        _memories[idx] = _memories[idx].copyWith(isFavorite: isFav);
      }
      if (_selectedMemory?.id == id) {
        _selectedMemory = _selectedMemory!.copyWith(isFavorite: isFav);
      }
      notifyListeners();
    } catch (_) {}
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
