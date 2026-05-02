import 'dart:io';
import 'package:flutter/material.dart';
import 'package:memory_map/models/user_model.dart';
import 'package:memory_map/services/api_service.dart';

class ProfileProvider extends ChangeNotifier {
  UserModel? _profile;
  List<AchievementModel> _achievements = [];
  Map<String, dynamic>? _moodOverview;
  List<Map<String, dynamic>> _yearlySummary = [];
  bool _isLoading = false;
  String? _error;

  UserModel? get profile => _profile;
  List<AchievementModel> get achievements => _achievements;
  Map<String, dynamic>? get moodOverview => _moodOverview;
  List<Map<String, dynamic>> get yearlySummary => _yearlySummary;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Load full profile data
  Future<void> loadProfile() async {
    _isLoading = true;
    notifyListeners();

    try {
      final res = await ApiService.getProfile();
      _profile = UserModel.fromJson(res['data']);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Update profile (name, location, bio, avatar)
  Future<bool> updateProfile({
    String? name,
    String? location,
    String? bio,
    File? profileImage,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await ApiService.updateProfile(
        name: name,
        location: location,
        bio: bio,
        profileImage: profileImage,
      );
      _profile = UserModel.fromJson(res['data']);
      _isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Failed to update profile.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Load achievements
  Future<void> loadAchievements() async {
    try {
      final res = await ApiService.getAchievements();
      _achievements = (res['data'] as List)
          .map((json) => AchievementModel.fromJson(json))
          .toList();
      notifyListeners();
    } catch (_) {}
  }

  /// Load mood overview
  Future<void> loadMoodOverview({String period = 'month'}) async {
    try {
      final res = await ApiService.getMoodOverview(period: period);
      _moodOverview = res['data'];
      notifyListeners();
    } catch (_) {}
  }

  /// Load yearly summary (for timeline year tabs)
  Future<void> loadYearlySummary() async {
    try {
      final res = await ApiService.getYearlySummary();
      _yearlySummary = (res['data'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
      notifyListeners();
    } catch (_) {}
  }

  /// Update preferences
  Future<void> updatePreferences({
    bool? backupToCloud,
    bool? notifications,
    bool? darkMode,
  }) async {
    try {
      await ApiService.updatePreferences(
        backupToCloud: backupToCloud,
        notifications: notifications,
        darkMode: darkMode,
      );
      await loadProfile(); // Refresh profile
    } catch (_) {}
  }

  /// Delete account
  Future<bool> deleteAccount() async {
    try {
      await ApiService.deleteAccount();
      await ApiService.clearToken();
      _profile = null;
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }
}
