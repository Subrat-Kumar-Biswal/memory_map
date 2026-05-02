// This service is deprecated. Use ApiService + AuthProvider instead.
// Kept as a stub to prevent import errors from any remaining references.

import 'package:memory_map/services/api_service.dart';

class AuthService {
  bool get isLoggedIn => ApiService.isLoggedIn;
  String? get userId => null; // Use AuthProvider.user.uid instead
}
