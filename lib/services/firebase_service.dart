// This service is deprecated. Use ApiService instead.
// Kept as a stub to prevent import errors from any remaining references.

import 'package:memory_map/services/api_service.dart';

class FirebaseService {
  // Delegate all operations to ApiService
  static Future<Map<String, dynamic>> getDashboardStats() =>
      ApiService.getDashboardStats();
}
