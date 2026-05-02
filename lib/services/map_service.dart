import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:memory_map/models/memory_model.dart';
import 'package:memory_map/models/mood_model.dart';

class MapService {
  /// Get map pin color based on mood
  static Color getPinColor(String mood) {
    return MoodModel.fromName(mood).color;
  }

  /// Filter memories by mood for map display
  static List<MemoryModel> filterByMood(List<MemoryModel> memories, String? mood) {
    if (mood == null || mood == 'All') return memories;
    return memories.where((m) => m.mood == mood).toList();
  }

  /// Filter memories by search query
  static List<MemoryModel> filterBySearch(List<MemoryModel> memories, String query) {
    if (query.trim().isEmpty) return memories;
    final lower = query.toLowerCase();
    return memories.where((m) =>
      m.title.toLowerCase().contains(lower) ||
      m.locationName.toLowerCase().contains(lower) ||
      m.story.toLowerCase().contains(lower)
    ).toList();
  }

  /// Convert memory to LatLng
  static LatLng memoryToLatLng(MemoryModel memory) {
    return LatLng(memory.location.latitude, memory.location.longitude);
  }

  /// Get bounding box for a list of memories
  static List<LatLng> getBounds(List<MemoryModel> memories) {
    if (memories.isEmpty) return [];
    double minLat = memories.first.location.latitude;
    double maxLat = memories.first.location.latitude;
    double minLng = memories.first.location.longitude;
    double maxLng = memories.first.location.longitude;
    for (final m in memories) {
      if (m.location.latitude < minLat) minLat = m.location.latitude;
      if (m.location.latitude > maxLat) maxLat = m.location.latitude;
      if (m.location.longitude < minLng) minLng = m.location.longitude;
      if (m.location.longitude > maxLng) maxLng = m.location.longitude;
    }
    return [LatLng(minLat, minLng), LatLng(maxLat, maxLng)];
  }

  /// Available filter options
  static const List<String> filterOptions = [
    'All', 'Happy', 'Sad', 'Angry', 'Love', 'Neutral', 'Excited', 'Calm', 'Proud',
  ];
}
