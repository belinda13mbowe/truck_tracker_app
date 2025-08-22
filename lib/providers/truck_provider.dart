import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import '../models/truck.dart';
import '../services/location_service.dart';

class TruckProvider with ChangeNotifier {
  final LocationService _locationService = LocationService();
  
  List<Truck> _trucks = [];
  Truck? _selectedTruck;
  Position? _currentUserLocation;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Truck> get trucks => _trucks;
  Truck? get selectedTruck => _selectedTruck;
  Position? get currentUserLocation => _currentUserLocation;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Initialize the provider with sample data
  Future<void> initialize() async {
    _setLoading(true);
    try {
      // Check location permissions
      await _locationService.checkLocationEnabled();
      await _locationService.requestLocationPermission();
      
      // Get current user location
      _currentUserLocation = await _locationService.getCurrentLocation();
      
      // Load sample trucks (replace with API call later)
      _loadSampleTrucks();
      
      _setError(null);
    } catch (e) {
      _setError('Failed to initialize: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Load sample truck data
  void _loadSampleTrucks() {
    _trucks = [
      Truck(
        id: '1',
        name: 'Truck Alpha',
        licensePlate: 'ABC-123',
        driverName: 'John Smith',
        driverPhone: '+1-555-0101',
        latitude: 37.7749,
        longitude: -122.4194,
        status: 'active',
        lastUpdated: DateTime.now(),
        speed: 65.0,
        fuelLevel: 85.0,
        currentLocation: 'San Francisco, CA',
      ),
      Truck(
        id: '2',
        name: 'Truck Beta',
        licensePlate: 'XYZ-789',
        driverName: 'Jane Doe',
        driverPhone: '+1-555-0102',
        latitude: 37.7849,
        longitude: -122.4094,
        status: 'active',
        lastUpdated: DateTime.now().subtract(const Duration(minutes: 5)),
        speed: 45.0,
        fuelLevel: 60.0,
        currentLocation: 'San Francisco, CA',
      ),
      Truck(
        id: '3',
        name: 'Truck Gamma',
        licensePlate: 'DEF-456',
        driverName: 'Mike Johnson',
        driverPhone: '+1-555-0103',
        latitude: 37.7649,
        longitude: -122.4294,
        status: 'maintenance',
        lastUpdated: DateTime.now().subtract(const Duration(hours: 2)),
        speed: 0.0,
        fuelLevel: 30.0,
        currentLocation: 'San Francisco, CA',
      ),
    ];
  }

  /// Select a truck
  void selectTruck(Truck truck) {
    _selectedTruck = truck;
    notifyListeners();
  }

  /// Update truck location
  void updateTruckLocation(String truckId, double latitude, double longitude, {double? speed}) {
    final index = _trucks.indexWhere((truck) => truck.id == truckId);
    if (index != -1) {
      _trucks[index] = _trucks[index].copyWith(
        latitude: latitude,
        longitude: longitude,
        speed: speed,
        lastUpdated: DateTime.now(),
      );
      
      // Update selected truck if it's the same one
      if (_selectedTruck?.id == truckId) {
        _selectedTruck = _trucks[index];
      }
      
      notifyListeners();
    }
  }

  /// Update truck status
  void updateTruckStatus(String truckId, String status) {
    final index = _trucks.indexWhere((truck) => truck.id == truckId);
    if (index != -1) {
      _trucks[index] = _trucks[index].copyWith(
        status: status,
        lastUpdated: DateTime.now(),
      );
      
      // Update selected truck if it's the same one
      if (_selectedTruck?.id == truckId) {
        _selectedTruck = _trucks[index];
      }
      
      notifyListeners();
    }
  }

  /// Add a new truck
  void addTruck(Truck truck) {
    _trucks.add(truck);
    notifyListeners();
  }

  /// Remove a truck
  void removeTruck(String truckId) {
    _trucks.removeWhere((truck) => truck.id == truckId);
    if (_selectedTruck?.id == truckId) {
      _selectedTruck = null;
    }
    notifyListeners();
  }

  /// Get trucks by status
  List<Truck> getTrucksByStatus(String status) {
    return _trucks.where((truck) => truck.status == status).toList();
  }

  /// Get active trucks
  List<Truck> get activeTrucks => getTrucksByStatus('active');

  /// Get trucks in maintenance
  List<Truck> get maintenanceTrucks => getTrucksByStatus('maintenance');

  /// Get offline trucks
  List<Truck> get offlineTrucks => getTrucksByStatus('offline');

  /// Start location tracking for a specific truck
  void startTruckTracking(String truckId) {
    // This would typically connect to a real-time service
    // For now, we'll simulate updates
    _simulateTruckUpdates(truckId);
  }

  /// Simulate truck location updates (replace with real API calls)
  void _simulateTruckUpdates(String truckId) {
    // This is just for demonstration
    // In a real app, you'd connect to a WebSocket or server-sent events
  }

  /// Set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Set error message
  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }

  /// Clear error
  void clearError() {
    _setError(null);
  }
}
