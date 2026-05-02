import 'package:flutter/material.dart';
import 'package:memory_map/models/user_model.dart';
import 'package:memory_map/services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => ApiService.isLoggedIn && _user != null;
  String get userName => _user?.displayName ?? 'Explorer';

  /// Initialize — check if there's a saved token and load user
  Future<void> init() async {
    await ApiService.init();
    if (ApiService.isLoggedIn) {
      try {
        final res = await ApiService.getMe();
        _user = UserModel.fromJson(res['data']);
      } catch (_) {
        // Token expired or invalid
        await ApiService.clearToken();
      }
    }
    notifyListeners();
  }

  /// Register with email & password
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await ApiService.register(
        name: name,
        email: email,
        password: password,
      );

      final data = res['data'];
      await ApiService.setToken(data['token']);
      _user = UserModel.fromJson(data['user']);

      _isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Connection failed. Check your network.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Login with email & password
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await ApiService.login(
        email: email,
        password: password,
      );

      final data = res['data'];
      await ApiService.setToken(data['token']);
      _user = UserModel.fromJson(data['user']);

      _isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Connection failed. Check your network.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Social auth (Google / Apple)
  Future<bool> socialLogin({
    required String name,
    required String email,
    String? photoUrl,
    required String provider,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await ApiService.socialAuth(
        name: name,
        email: email,
        profileImage: photoUrl,
        provider: provider,
      );

      final data = res['data'];
      await ApiService.setToken(data['token']);
      _user = UserModel.fromJson(data['user']);

      _isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Connection failed. Check your network.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    await ApiService.clearToken();
    _user = null;
    notifyListeners();
  }

  /// Refresh user data from server
  Future<void> refreshUser() async {
    try {
      final res = await ApiService.getMe();
      _user = UserModel.fromJson(res['data']);
      notifyListeners();
    } catch (_) {}
  }

  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
