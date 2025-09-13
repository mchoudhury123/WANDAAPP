import 'package:geolocator/geolocator.dart';
import '../../data/models/worksite_model.dart';

class LocationUtils {
  /// Calculate distance between two points in meters
  static double calculateDistance(
    double lat1, double lng1,
    double lat2, double lng2,
  ) {
    return Geolocator.distanceBetween(lat1, lng1, lat2, lng2);
  }

  /// Check if current location is within worksite geofence
  static bool isWithinGeofence(
    Position currentPosition,
    WorksiteModel worksite,
  ) {
    final distance = calculateDistance(
      currentPosition.latitude,
      currentPosition.longitude,
      worksite.geo.lat,
      worksite.geo.lng,
    );
    
    return distance <= worksite.radiusMeters;
  }

  /// Get current position with error handling
  static Future<Position?> getCurrentPosition() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled');
      }

      // Check location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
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
      throw Exception('Failed to get current position: $e');
    }
  }

  /// Check if clock action is allowed based on time window
  static bool isWithinClockWindow(DateTime shiftStart, DateTime currentTime) {
    final windowStart = shiftStart.subtract(const Duration(hours: 2));
    final windowEnd = shiftStart.add(const Duration(hours: 2));
    
    return currentTime.isAfter(windowStart) && currentTime.isBefore(windowEnd);
  }

  /// Get location accuracy description
  static String getAccuracyDescription(double accuracy) {
    if (accuracy <= 5) {
      return 'Excellent';
    } else if (accuracy <= 10) {
      return 'Good';
    } else if (accuracy <= 20) {
      return 'Fair';
    } else {
      return 'Poor';
    }
  }
}
