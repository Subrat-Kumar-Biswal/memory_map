import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Central HTTP client that communicates with the Node.js backend.
/// Handles JWT token storage, multipart uploads, and error parsing.
class ApiService {
  // Change this to your backend URL
  // Android emulator: http://10.0.2.2:5000
  // iOS simulator:   http://localhost:5000
  // Physical device:  http://<your-ip>:5000
  static const String baseUrl = 'http://10.0.2.2:5000/api';

  static String? _token;

  // ═══════════════════════════════════════════════════════════
  //  TOKEN MANAGEMENT
  // ═══════════════════════════════════════════════════════════

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');
  }

  static Future<void> setToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  static Future<void> clearToken() async {
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  static bool get isLoggedIn => _token != null && _token!.isNotEmpty;
  static String? get token => _token;

  // ═══════════════════════════════════════════════════════════
  //  HTTP HEADERS
  // ═══════════════════════════════════════════════════════════

  static Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
      };

  // ═══════════════════════════════════════════════════════════
  //  AUTH ENDPOINTS
  // ═══════════════════════════════════════════════════════════

  /// Register a new user
  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: _headers,
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );
    return _handleResponse(response);
  }

  /// Login with email & password
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );
    return _handleResponse(response);
  }

  /// Social login (Google/Apple)
  static Future<Map<String, dynamic>> socialAuth({
    required String name,
    required String email,
    String? profileImage,
    required String provider, // 'google' or 'apple'
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/social'),
      headers: _headers,
      body: jsonEncode({
        'name': name,
        'email': email,
        'profileImage': profileImage,
        'provider': provider,
      }),
    );
    return _handleResponse(response);
  }

  /// Get current user data
  static Future<Map<String, dynamic>> getMe() async {
    final response = await http.get(
      Uri.parse('$baseUrl/auth/me'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// Change password
  static Future<Map<String, dynamic>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/auth/change-password'),
      headers: _headers,
      body: jsonEncode({
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      }),
    );
    return _handleResponse(response);
  }

  // ═══════════════════════════════════════════════════════════
  //  MEMORY ENDPOINTS
  // ═══════════════════════════════════════════════════════════

  /// Create a new memory with images and optional voice note
  static Future<Map<String, dynamic>> createMemory({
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
    bool isPrivate = true,
    List<File>? imageFiles,
    File? voiceNoteFile,
    int? voiceDuration,
  }) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/memories'),
    );

    request.headers['Authorization'] = 'Bearer $_token';

    // Text fields
    request.fields['title'] = title;
    if (story != null) request.fields['story'] = story;
    request.fields['mood'] = mood;
    request.fields['moodEmoji'] = moodEmoji;
    request.fields['latitude'] = latitude.toString();
    request.fields['longitude'] = longitude.toString();
    if (address != null) request.fields['address'] = address;
    if (placeName != null) request.fields['placeName'] = placeName;
    if (memoryDate != null) {
      request.fields['memoryDate'] = memoryDate.toIso8601String();
    }
    if (tags != null) request.fields['tags'] = jsonEncode(tags);
    request.fields['isPrivate'] = isPrivate.toString();
    if (voiceDuration != null) {
      request.fields['voiceDuration'] = voiceDuration.toString();
    }

    // Image files
    if (imageFiles != null) {
      for (final file in imageFiles) {
        final ext = file.path.split('.').last.toLowerCase();
        request.files.add(await http.MultipartFile.fromPath(
          'images',
          file.path,
          contentType: MediaType('image', ext == 'jpg' ? 'jpeg' : ext),
        ));
      }
    }

    // Voice note file
    if (voiceNoteFile != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'voiceNote',
        voiceNoteFile.path,
        contentType: MediaType('audio', 'aac'),
      ));
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return _handleResponse(response);
  }

  /// Get all memories with pagination and filters
  static Future<Map<String, dynamic>> getMemories({
    int page = 1,
    int limit = 20,
    String? mood,
    String? tag,
    String? search,
    String sortBy = 'memoryDate',
    String order = 'desc',
    bool? favorite,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
      'sortBy': sortBy,
      'order': order,
    };
    if (mood != null) params['mood'] = mood;
    if (tag != null) params['tag'] = tag;
    if (search != null) params['search'] = search;
    if (favorite == true) params['favorite'] = 'true';

    final uri = Uri.parse('$baseUrl/memories').replace(queryParameters: params);
    final response = await http.get(uri, headers: _headers);
    return _handleResponse(response);
  }

  /// Get a single memory by ID
  static Future<Map<String, dynamic>> getMemory(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/memories/$id'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// Update a memory
  static Future<Map<String, dynamic>> updateMemory({
    required String id,
    String? title,
    String? story,
    String? mood,
    String? moodEmoji,
    bool? isFavorite,
    List<File>? newImageFiles,
  }) async {
    final request = http.MultipartRequest(
      'PUT',
      Uri.parse('$baseUrl/memories/$id'),
    );

    request.headers['Authorization'] = 'Bearer $_token';

    if (title != null) request.fields['title'] = title;
    if (story != null) request.fields['story'] = story;
    if (mood != null) request.fields['mood'] = mood;
    if (moodEmoji != null) request.fields['moodEmoji'] = moodEmoji;
    if (isFavorite != null) {
      request.fields['isFavorite'] = isFavorite.toString();
    }

    if (newImageFiles != null) {
      for (final file in newImageFiles) {
        final ext = file.path.split('.').last.toLowerCase();
        request.files.add(await http.MultipartFile.fromPath(
          'images',
          file.path,
          contentType: MediaType('image', ext == 'jpg' ? 'jpeg' : ext),
        ));
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return _handleResponse(response);
  }

  /// Delete a memory
  static Future<Map<String, dynamic>> deleteMemory(String id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/memories/$id'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// Toggle favorite on a memory
  static Future<Map<String, dynamic>> toggleFavorite(String id) async {
    final response = await http.patch(
      Uri.parse('$baseUrl/memories/$id/favorite'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// Get map pins (lightweight data for map view)
  static Future<Map<String, dynamic>> getMapPins({String? mood}) async {
    final params = <String, String>{};
    if (mood != null && mood != 'All') params['mood'] = mood;

    final uri =
        Uri.parse('$baseUrl/memories/map-pins').replace(queryParameters: params.isNotEmpty ? params : null);
    final response = await http.get(uri, headers: _headers);
    return _handleResponse(response);
  }

  /// Get timeline (memories grouped by month)
  static Future<Map<String, dynamic>> getTimeline({String? year}) async {
    final params = <String, String>{};
    if (year != null) params['year'] = year;

    final uri =
        Uri.parse('$baseUrl/memories/timeline').replace(queryParameters: params.isNotEmpty ? params : null);
    final response = await http.get(uri, headers: _headers);
    return _handleResponse(response);
  }

  /// Get related memories
  static Future<Map<String, dynamic>> getRelatedMemories(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/memories/$id/related'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // ═══════════════════════════════════════════════════════════
  //  PROFILE ENDPOINTS
  // ═══════════════════════════════════════════════════════════

  /// Get user profile
  static Future<Map<String, dynamic>> getProfile() async {
    final response = await http.get(
      Uri.parse('$baseUrl/profile'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// Update user profile (with optional avatar)
  static Future<Map<String, dynamic>> updateProfile({
    String? name,
    String? location,
    String? bio,
    File? profileImage,
  }) async {
    final request = http.MultipartRequest(
      'PUT',
      Uri.parse('$baseUrl/profile'),
    );

    request.headers['Authorization'] = 'Bearer $_token';

    if (name != null) request.fields['name'] = name;
    if (location != null) request.fields['location'] = location;
    if (bio != null) request.fields['bio'] = bio;

    if (profileImage != null) {
      final ext = profileImage.path.split('.').last.toLowerCase();
      request.files.add(await http.MultipartFile.fromPath(
        'profileImage',
        profileImage.path,
        contentType: MediaType('image', ext == 'jpg' ? 'jpeg' : ext),
      ));
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return _handleResponse(response);
  }

  /// Update preferences
  static Future<Map<String, dynamic>> updatePreferences({
    bool? backupToCloud,
    bool? notifications,
    bool? darkMode,
  }) async {
    final body = <String, dynamic>{};
    if (backupToCloud != null) body['backupToCloud'] = backupToCloud;
    if (notifications != null) body['notifications'] = notifications;
    if (darkMode != null) body['darkMode'] = darkMode;

    final response = await http.put(
      Uri.parse('$baseUrl/profile/preferences'),
      headers: _headers,
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }

  /// Get achievements
  static Future<Map<String, dynamic>> getAchievements() async {
    final response = await http.get(
      Uri.parse('$baseUrl/profile/achievements'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// Delete account
  static Future<Map<String, dynamic>> deleteAccount() async {
    final response = await http.delete(
      Uri.parse('$baseUrl/profile/account'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // ═══════════════════════════════════════════════════════════
  //  ANALYTICS ENDPOINTS
  // ═══════════════════════════════════════════════════════════

  /// Get dashboard stats (home screen)
  static Future<Map<String, dynamic>> getDashboardStats() async {
    final response = await http.get(
      Uri.parse('$baseUrl/analytics/dashboard'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// Get mood overview for profile
  static Future<Map<String, dynamic>> getMoodOverview({
    String period = 'month',
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl/analytics/mood-overview?period=$period'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// Get yearly summary
  static Future<Map<String, dynamic>> getYearlySummary() async {
    final response = await http.get(
      Uri.parse('$baseUrl/analytics/yearly-summary'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// Export all data
  static Future<Map<String, dynamic>> exportData() async {
    final response = await http.get(
      Uri.parse('$baseUrl/analytics/export'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  // ═══════════════════════════════════════════════════════════
  //  RESPONSE HANDLER
  // ═══════════════════════════════════════════════════════════

  static Map<String, dynamic> _handleResponse(http.Response response) {
    final body = jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return body;
    }

    throw ApiException(
      statusCode: response.statusCode,
      message: body['message'] ?? 'Something went wrong',
    );
  }
}

/// Custom exception for API errors
class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException({required this.statusCode, required this.message});

  @override
  String toString() => 'ApiException($statusCode): $message';

  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isNotFound => statusCode == 404;
}
