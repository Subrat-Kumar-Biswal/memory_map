class LocationModel {
  final double latitude;
  final double longitude;
  final String name;
  final String? address;
  final String? city;
  final String? country;

  LocationModel({
    required this.latitude,
    required this.longitude,
    required this.name,
    this.address,
    this.city,
    this.country,
  });

  /// Create from Map
  factory LocationModel.fromMap(Map<String, dynamic> map) {
    return LocationModel(
      latitude: (map['latitude'] ?? 0.0).toDouble(),
      longitude: (map['longitude'] ?? 0.0).toDouble(),
      name: map['name'] ?? '',
      address: map['address'],
      city: map['city'],
      country: map['country'],
    );
  }

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'name': name,
      'address': address,
      'city': city,
      'country': country,
    };
  }

  /// Full display string
  String get displayName {
    if (city != null && country != null) {
      return '$name, $city, $country';
    }
    if (city != null) {
      return '$name, $city';
    }
    return name;
  }

  /// Short display string
  String get shortName => name;

  /// copyWith
  LocationModel copyWith({
    double? latitude,
    double? longitude,
    String? name,
    String? address,
    String? city,
    String? country,
  }) {
    return LocationModel(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      name: name ?? this.name,
      address: address ?? this.address,
      city: city ?? this.city,
      country: country ?? this.country,
    );
  }

  /// Default / empty location
  factory LocationModel.empty() {
    return LocationModel(
      latitude: 0.0,
      longitude: 0.0,
      name: 'Unknown',
    );
  }

  @override
  String toString() =>
      'LocationModel(name: $name, lat: $latitude, lng: $longitude)';
}
