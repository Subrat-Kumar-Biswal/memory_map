class MemoryModel {
  final String id;
  final String userId;
  final String title;
  final String story;
  final String mood;
  final String moodEmoji;
  final List<MemoryImage> images;
  final VoiceNote voiceNote;
  final MemoryLocation location;
  final DateTime memoryDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String> tags;
  final bool isFavorite;
  final bool isPrivate;

  MemoryModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.story,
    required this.mood,
    required this.moodEmoji,
    required this.images,
    required this.voiceNote,
    required this.location,
    required this.memoryDate,
    required this.createdAt,
    required this.updatedAt,
    this.tags = const [],
    this.isFavorite = false,
    this.isPrivate = true,
  });

  /// Create from API JSON response
  factory MemoryModel.fromJson(Map<String, dynamic> json) {
    return MemoryModel(
      id: json['_id'] ?? json['id'] ?? '',
      userId: json['userId'] ?? '',
      title: json['title'] ?? '',
      story: json['story'] ?? '',
      mood: json['mood'] ?? 'Happy',
      moodEmoji: json['moodEmoji'] ?? '😊',
      images: json['images'] != null
          ? (json['images'] as List)
              .map((img) => MemoryImage.fromJson(img))
              .toList()
          : [],
      voiceNote: json['voiceNote'] != null
          ? VoiceNote.fromJson(json['voiceNote'])
          : VoiceNote.empty(),
      location: json['location'] != null
          ? MemoryLocation.fromJson(json['location'])
          : MemoryLocation.empty(),
      memoryDate: json['memoryDate'] != null
          ? DateTime.parse(json['memoryDate'])
          : DateTime.now(),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
      tags: json['tags'] != null ? List<String>.from(json['tags']) : [],
      isFavorite: json['isFavorite'] ?? false,
      isPrivate: json['isPrivate'] ?? true,
    );
  }

  /// First image URL (for cards/previews)
  String? get firstImageUrl =>
      images.isNotEmpty ? images.first.url : null;

  /// All image URLs as flat list
  List<String> get imageUrls => images.map((img) => img.url).toList();

  /// Has voice note
  bool get hasVoiceNote => voiceNote.url.isNotEmpty;

  /// Location name shorthand
  String get locationName => location.placeName.isNotEmpty
      ? location.placeName
      : location.address;

  /// copyWith
  MemoryModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? story,
    String? mood,
    String? moodEmoji,
    List<MemoryImage>? images,
    VoiceNote? voiceNote,
    MemoryLocation? location,
    DateTime? memoryDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? tags,
    bool? isFavorite,
    bool? isPrivate,
  }) {
    return MemoryModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      story: story ?? this.story,
      mood: mood ?? this.mood,
      moodEmoji: moodEmoji ?? this.moodEmoji,
      images: images ?? this.images,
      voiceNote: voiceNote ?? this.voiceNote,
      location: location ?? this.location,
      memoryDate: memoryDate ?? this.memoryDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
      isPrivate: isPrivate ?? this.isPrivate,
    );
  }

  /// Empty memory for initialization
  factory MemoryModel.empty() {
    return MemoryModel(
      id: '',
      userId: '',
      title: '',
      story: '',
      mood: 'Happy',
      moodEmoji: '😊',
      images: [],
      voiceNote: VoiceNote.empty(),
      location: MemoryLocation.empty(),
      memoryDate: DateTime.now(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  @override
  String toString() => 'MemoryModel(id: $id, title: $title, mood: $mood)';
}

/// Image stored in Cloudinary
class MemoryImage {
  final String url;
  final String publicId;

  const MemoryImage({
    required this.url,
    required this.publicId,
  });

  factory MemoryImage.fromJson(Map<String, dynamic> json) {
    return MemoryImage(
      url: json['url'] ?? '',
      publicId: json['publicId'] ?? '',
    );
  }
}

/// Voice note stored in Cloudinary
class VoiceNote {
  final String url;
  final String publicId;
  final int duration; // seconds

  const VoiceNote({
    required this.url,
    required this.publicId,
    required this.duration,
  });

  factory VoiceNote.fromJson(Map<String, dynamic> json) {
    return VoiceNote(
      url: json['url'] ?? '',
      publicId: json['publicId'] ?? '',
      duration: json['duration'] ?? 0,
    );
  }

  factory VoiceNote.empty() {
    return const VoiceNote(url: '', publicId: '', duration: 0);
  }

  /// Formatted duration string (e.g. "01:32")
  String get formattedDuration {
    final minutes = (duration ~/ 60).toString().padLeft(2, '0');
    final seconds = (duration % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

/// Location embedded in memory
class MemoryLocation {
  final double latitude;
  final double longitude;
  final String address;
  final String placeName;

  const MemoryLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.placeName,
  });

  factory MemoryLocation.fromJson(Map<String, dynamic> json) {
    return MemoryLocation(
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      address: json['address'] ?? '',
      placeName: json['placeName'] ?? '',
    );
  }

  factory MemoryLocation.empty() {
    return const MemoryLocation(
      latitude: 0.0,
      longitude: 0.0,
      address: '',
      placeName: '',
    );
  }
}
