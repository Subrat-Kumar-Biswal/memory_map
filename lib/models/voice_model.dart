class VoiceNoteModel {
  final String id;
  final String memoryId;
  final String filePath;
  final String? downloadUrl;
  final Duration duration;
  final DateTime recordedAt;

  VoiceNoteModel({
    required this.id,
    required this.memoryId,
    required this.filePath,
    this.downloadUrl,
    required this.duration,
    required this.recordedAt,
  });

  /// Create from Map
  factory VoiceNoteModel.fromMap(Map<String, dynamic> map) {
    return VoiceNoteModel(
      id: map['id'] ?? '',
      memoryId: map['memoryId'] ?? '',
      filePath: map['filePath'] ?? '',
      downloadUrl: map['downloadUrl'],
      duration: Duration(milliseconds: map['durationMs'] ?? 0),
      recordedAt: map['recordedAt'] is DateTime
          ? map['recordedAt']
          : DateTime.parse(
              map['recordedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'memoryId': memoryId,
      'filePath': filePath,
      'downloadUrl': downloadUrl,
      'durationMs': duration.inMilliseconds,
      'recordedAt': recordedAt.toIso8601String(),
    };
  }

  /// Formatted duration string (e.g. "01:32")
  String get formattedDuration {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// copyWith
  VoiceNoteModel copyWith({
    String? id,
    String? memoryId,
    String? filePath,
    String? downloadUrl,
    Duration? duration,
    DateTime? recordedAt,
  }) {
    return VoiceNoteModel(
      id: id ?? this.id,
      memoryId: memoryId ?? this.memoryId,
      filePath: filePath ?? this.filePath,
      downloadUrl: downloadUrl ?? this.downloadUrl,
      duration: duration ?? this.duration,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }

  /// Empty voice note
  factory VoiceNoteModel.empty() {
    return VoiceNoteModel(
      id: '',
      memoryId: '',
      filePath: '',
      duration: Duration.zero,
      recordedAt: DateTime.now(),
    );
  }

  @override
  String toString() =>
      'VoiceNoteModel(id: $id, duration: $formattedDuration)';
}
