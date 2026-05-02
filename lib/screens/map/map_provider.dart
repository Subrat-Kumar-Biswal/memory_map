import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:memory_map/models/memory_model.dart';
import 'package:memory_map/services/location_service.dart';
import 'package:memory_map/services/map_service.dart';

class MapScreenProvider extends ChangeNotifier {
  final LocationService _locationService = LocationService();

  LatLng _center = const LatLng(20.5937, 78.9629);
  double _zoom = 14.0;
  String _selectedFilter = 'All';
  String _searchQuery = '';
  List<MemoryModel> _memories = [];
  List<MemoryModel> _filtered = [];
  MemoryModel? _previewMemory;
  bool _isSearching = false;

  LatLng get center => _center;
  double get zoom => _zoom;
  String get selectedFilter => _selectedFilter;
  String get searchQuery => _searchQuery;
  List<MemoryModel> get filteredMemories => _filtered;
  MemoryModel? get previewMemory => _previewMemory;
  bool get isSearching => _isSearching;
  List<String> get filterOptions => MapService.filterOptions;

  Future<void> init() async {
    final pos = await _locationService.getCurrentPosition();
    if (pos != null) {
      _center = LatLng(pos.latitude, pos.longitude);
      notifyListeners();
    }
  }

  void setMemories(List<MemoryModel> memories) {
    _memories = memories;
    _applyFilters();
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    _applyFilters();
  }

  void setSearch(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void selectPreview(MemoryModel? memory) {
    _previewMemory = memory;
    notifyListeners();
  }

  Future<LatLng?> searchPlace(String place) async {
    _isSearching = true;
    notifyListeners();
    final loc = await _locationService.getLocationFromAddress(place);
    _isSearching = false;
    if (loc != null) {
      _center = LatLng(loc.latitude, loc.longitude);
      _zoom = 15.0;
      notifyListeners();
      return _center;
    }
    notifyListeners();
    return null;
  }

  void _applyFilters() {
    var result = MapService.filterByMood(_memories, _selectedFilter);
    result = MapService.filterBySearch(result, _searchQuery);
    _filtered = result;
    notifyListeners();
  }

  Color getPinColor(String mood) => MapService.getPinColor(mood);
}
