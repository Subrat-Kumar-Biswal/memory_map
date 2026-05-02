class UserModel {
  final String uid;
  final String displayName;
  final String email;
  final String? photoUrl;
  final String? location;
  final String? bio;
  final DateTime createdAt;
  final int totalMemories;
  final int totalPlaces;
  final int currentStreak;
  final int longestStreak;
  final bool isPro;
  final List<AchievementModel> achievements;
  final UserPreferences preferences;

  UserModel({
    required this.uid,
    required this.displayName,
    required this.email,
    this.photoUrl,
    this.location,
    this.bio,
    required this.createdAt,
    this.totalMemories = 0,
    this.totalPlaces = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.isPro = false,
    this.achievements = const [],
    this.preferences = const UserPreferences(),
  });

  /// Create from API JSON response
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['_id'] ?? json['id'] ?? '',
      displayName: json['name'] ?? '',
      email: json['email'] ?? '',
      photoUrl: json['profileImage'],
      location: json['location'],
      bio: json['bio'],
      createdAt: json['joinedDate'] != null
          ? DateTime.parse(json['joinedDate'])
          : DateTime.now(),
      totalMemories: json['totalMemories'] ?? 0,
      totalPlaces: json['totalPlaces'] ?? 0,
      currentStreak: json['currentStreak'] ?? 0,
      longestStreak: json['longestStreak'] ?? 0,
      isPro: json['isPro'] ?? false,
      achievements: json['achievements'] != null
          ? (json['achievements'] as List)
              .map((a) => AchievementModel.fromJson(a))
              .toList()
          : [],
      preferences: json['preferences'] != null
          ? UserPreferences.fromJson(json['preferences'])
          : const UserPreferences(),
    );
  }

  /// Convert to JSON for API requests
  Map<String, dynamic> toJson() {
    return {
      'name': displayName,
      'email': email,
      'profileImage': photoUrl,
      'location': location,
      'bio': bio,
    };
  }

  /// Free tier memory limit
  static const int freeMemoryLimit = 20;

  /// Check if user can add more memories
  bool get canAddMemory => isPro || totalMemories < freeMemoryLimit;

  /// Get remaining free memories
  int get remainingFreeMemories =>
      isPro ? -1 : (freeMemoryLimit - totalMemories).clamp(0, freeMemoryLimit);

  /// copyWith
  UserModel copyWith({
    String? uid,
    String? displayName,
    String? email,
    String? photoUrl,
    String? location,
    String? bio,
    DateTime? createdAt,
    int? totalMemories,
    int? totalPlaces,
    int? currentStreak,
    int? longestStreak,
    bool? isPro,
    List<AchievementModel>? achievements,
    UserPreferences? preferences,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      location: location ?? this.location,
      bio: bio ?? this.bio,
      createdAt: createdAt ?? this.createdAt,
      totalMemories: totalMemories ?? this.totalMemories,
      totalPlaces: totalPlaces ?? this.totalPlaces,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      isPro: isPro ?? this.isPro,
      achievements: achievements ?? this.achievements,
      preferences: preferences ?? this.preferences,
    );
  }

  /// Empty user for initialization
  factory UserModel.empty() {
    return UserModel(
      uid: '',
      displayName: '',
      email: '',
      createdAt: DateTime.now(),
    );
  }

  @override
  String toString() =>
      'UserModel(uid: $uid, displayName: $displayName, isPro: $isPro)';
}

class AchievementModel {
  final String key;
  final String title;
  final String emoji;
  final bool unlocked;
  final DateTime? unlockedAt;

  const AchievementModel({
    required this.key,
    required this.title,
    required this.emoji,
    this.unlocked = false,
    this.unlockedAt,
  });

  factory AchievementModel.fromJson(Map<String, dynamic> json) {
    return AchievementModel(
      key: json['key'] ?? '',
      title: json['title'] ?? '',
      emoji: json['emoji'] ?? '',
      unlocked: json['unlocked'] ?? (json['unlockedAt'] != null),
      unlockedAt: json['unlockedAt'] != null
          ? DateTime.parse(json['unlockedAt'])
          : null,
    );
  }
}

class UserPreferences {
  final bool backupToCloud;
  final bool notifications;
  final bool darkMode;

  const UserPreferences({
    this.backupToCloud = true,
    this.notifications = true,
    this.darkMode = false,
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      backupToCloud: json['backupToCloud'] ?? true,
      notifications: json['notifications'] ?? true,
      darkMode: json['darkMode'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'backupToCloud': backupToCloud,
      'notifications': notifications,
      'darkMode': darkMode,
    };
  }
}
