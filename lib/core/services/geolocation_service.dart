import 'package:geolocator/geolocator.dart';

class GeolocationService {
  static final GeolocationService _instance = GeolocationService._internal();
  factory GeolocationService() => _instance;
  GeolocationService._internal();

  /// Check if location services are enabled
  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  /// Check location permissions
  Future<LocationPermission> checkPermission() async {
    return await Geolocator.checkPermission();
  }

  /// Request location permissions
  Future<LocationPermission> requestPermission() async {
    return await Geolocator.requestPermission();
  }

  /// Get current position
  Future<Position?> getCurrentPosition() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled.');
      }

      // Check permissions
      LocationPermission permission = await checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permissions are denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permissions are permanently denied');
      }

      // Get current position
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      print('Error getting current position: $e');
      return null;
    }
  }

  /// Calculate distance between two points in meters
  double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }

  /// Check if user is within radius of a worksite
  bool isWithinRadius(
    double userLat,
    double userLon,
    double worksiteLat,
    double worksiteLon,
    double radiusMeters,
  ) {
    double distance = calculateDistance(userLat, userLon, worksiteLat, worksiteLon);
    return distance <= radiusMeters;
  }

  /// Get location status message
  Future<String> getLocationStatus() async {
    try {
      bool serviceEnabled = await isLocationServiceEnabled();
      if (!serviceEnabled) {
        return 'Location services are disabled. Please enable location services.';
      }

      LocationPermission permission = await checkPermission();
      switch (permission) {
        case LocationPermission.denied:
          return 'Location permission denied. Please grant location permission.';
        case LocationPermission.deniedForever:
          return 'Location permission permanently denied. Please enable in settings.';
        case LocationPermission.whileInUse:
        case LocationPermission.always:
          return 'Location services are ready.';
        case LocationPermission.unableToDetermine:
          return 'Unable to determine location permission.';
      }
    } catch (e) {
      return 'Error checking location status: $e';
    }
  }
}
