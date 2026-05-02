import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:memory_map/models/location_model.dart';

class LocationService {
  // ── Permission Handling ───────────────────────────────────────

  /// Check and request location permissions
  Future<bool> checkAndRequestPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  /// Open device location settings
  Future<bool> openLocationSettings() async {
    return await Geolocator.openLocationSettings();
  }

  /// Open app settings (for permanently denied permissions)
  Future<bool> openAppSettings() async {
    return await Geolocator.openAppSettings();
  }

  // ── Get Current Location ──────────────────────────────────────

  /// Get current GPS position
  Future<Position?> getCurrentPosition() async {
    final hasPermission = await checkAndRequestPermission();
    if (!hasPermission) return null;

    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      return null;
    }
  }

  /// Get current location as LocationModel (with reverse geocoding)
  Future<LocationModel?> getCurrentLocation() async {
    final position = await getCurrentPosition();
    if (position == null) return null;

    return await getLocationFromCoordinates(
      position.latitude,
      position.longitude,
    );
  }

  // ── Geocoding ─────────────────────────────────────────────────

  /// Reverse geocode: coordinates → location name
  Future<LocationModel?> getLocationFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final placemarks = await placemarkFromCoordinates(latitude, longitude);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final name = place.name ?? place.locality ?? 'Unknown';
        final city = place.locality ?? place.subAdministrativeArea;
        final country = place.country;
        final address = [
          place.street,
          place.subLocality,
          place.locality,
          place.postalCode,
        ].where((e) => e != null && e.isNotEmpty).join(', ');

        return LocationModel(
          latitude: latitude,
          longitude: longitude,
          name: name,
          address: address,
          city: city,
          country: country,
        );
      }
      return null;
    } catch (e) {
      return LocationModel(
        latitude: latitude,
        longitude: longitude,
        name: 'Lat: ${latitude.toStringAsFixed(4)}, Lng: ${longitude.toStringAsFixed(4)}',
      );
    }
  }

  /// Forward geocode: place name → coordinates
  Future<LocationModel?> getLocationFromAddress(String address) async {
    try {
      final locations = await locationFromAddress(address);

      if (locations.isNotEmpty) {
        final location = locations.first;
        // Reverse geocode to get full address details
        return await getLocationFromCoordinates(
          location.latitude,
          location.longitude,
        );
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Search places by query (returns multiple results)
  Future<List<LocationModel>> searchPlaces(String query) async {
    if (query.trim().isEmpty) return [];

    try {
      final locations = await locationFromAddress(query.trim());

      final results = <LocationModel>[];
      for (final loc in locations) {
        final model = await getLocationFromCoordinates(
          loc.latitude,
          loc.longitude,
        );
        if (model != null) {
          results.add(model);
        }
      }
      return results;
    } catch (e) {
      return [];
    }
  }

  // ── Distance Calculations ─────────────────────────────────────

  /// Calculate distance between two points (in meters)
  double calculateDistance(
    double lat1,
    double lng1,
    double lat2,
    double lng2,
  ) {
    return Geolocator.distanceBetween(lat1, lng1, lat2, lng2);
  }

  /// Get formatted distance string
  String getFormattedDistance(double distanceInMeters) {
    if (distanceInMeters < 1000) {
      return '${distanceInMeters.round()} m';
    } else {
      return '${(distanceInMeters / 1000).toStringAsFixed(1)} km';
    }
  }

  // ── Location Stream ───────────────────────────────────────────

  /// Stream of position updates
  Stream<Position> getPositionStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // minimum 10m change
      ),
    );
  }
}
