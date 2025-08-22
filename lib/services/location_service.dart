import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'dart:developer' as developer;

class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  bool _isLocationEnabled = false;
  bool _isPermissionGranted = false;

  bool get isLocationEnabled => _isLocationEnabled;
  bool get isPermissionGranted => _isPermissionGranted;

  /// Check if location services are enabled
  Future<bool> checkLocationEnabled() async {
    try {
      _isLocationEnabled = await Geolocator.isLocationServiceEnabled();
      return _isLocationEnabled;
    } catch (e) {
      developer.log('Error checking location service: $e', name: 'LocationService');
      return false;
    }
  }

  /// Request location permissions
  Future<bool> requestLocationPermission() async {
    try {
      // Check if permission is already granted
      LocationPermission permission = await Geolocator.checkPermission();
      
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      
      if (permission == LocationPermission.deniedForever) {
        // Permission denied forever, user needs to enable in settings
        _isPermissionGranted = false;
        return false;
      }
      
      _isPermissionGranted = permission == LocationPermission.whileInUse || 
                             permission == LocationPermission.always;
      
      return _isPermissionGranted;
    } catch (e) {
      developer.log('Error requesting location permission: $e', name: 'LocationService');
      return false;
    }
  }

  /// Get current location
  Future<Position?> getCurrentLocation() async {
    try {
      if (!_isPermissionGranted) {
        bool granted = await requestLocationPermission();
        if (!granted) return null;
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      developer.log('Error getting current location: $e', name: 'LocationService');
      return null;
    }
  }

  /// Get address from coordinates
  Future<String?> getAddressFromCoordinates(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return '${place.street}, ${place.locality}, ${place.administrativeArea}';
      }
      return null;
    } catch (e) {
      developer.log('Error getting address: $e', name: 'LocationService');
      return null;
    }
  }

  /// Calculate distance between two points
  double calculateDistance(double startLatitude, double startLongitude, 
                          double endLatitude, double endLongitude) {
    return Geolocator.distanceBetween(
      startLatitude, startLongitude, endLatitude, endLongitude,
    );
  }

  /// Start location updates
  Stream<Position>? startLocationUpdates() {
    try {
      if (!_isPermissionGranted) return null;
      
      const LocationSettings locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update every 10 meters
      );
      
      return Geolocator.getPositionStream(locationSettings: locationSettings);
    } catch (e) {
      developer.log('Error starting location updates: $e', name: 'LocationService');
      return null;
    }
  }

  /// Stop location updates
  void stopLocationUpdates() {
    // Geolocator automatically manages the stream
  }
}
