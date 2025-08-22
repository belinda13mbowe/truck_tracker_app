import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  String? _currentUserEmail;
  String? _currentUserType;
  String? _error;
  bool _isLoading = false;

  // Getters
  bool get isAuthenticated => _isAuthenticated;
  String? get currentUserEmail => _currentUserEmail;
  String? get currentUserType => _currentUserType;
  String? get error => _error;
  bool get isLoading => _isLoading;

  // Sample user credentials for testing
  static const Map<String, Map<String, String>> _sampleUsers = {
    'driver': {
      'email': 'driver@trucktracker.com',
      'password': 'password123',
      'name': 'John Driver',
    },
    'admin': {
      'email': 'admin@trucktracker.com',
      'password': 'password123',
      'name': 'Sarah Admin',
    },
    'owner': {
      'email': 'owner@trucktracker.com',
      'password': 'password123',
      'name': 'Mike Owner',
    },
  };

  /// Initialize authentication state
  Future<void> initialize() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isAuthenticated = prefs.getBool('isAuthenticated') ?? false;
      _currentUserEmail = prefs.getString('userEmail');
      _currentUserType = prefs.getString('userType');
      
      if (_isAuthenticated && _currentUserEmail != null && _currentUserType != null) {
        // User is already logged in, restore session
        _error = null;
      }
    } catch (e) {
      _error = 'Failed to restore session: $e';
    } finally {
      notifyListeners();
    }
  }

  /// Login user
  Future<bool> login({
    required String email,
    required String password,
    required String userType,
  }) async {
    _setLoading(true);
    _setError(null);

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // Check if user exists and credentials are correct
      if (_sampleUsers.containsKey(userType)) {
        final user = _sampleUsers[userType]!;
        if (user['email'] == email && user['password'] == password) {
          // Login successful
          _isAuthenticated = true;
          _currentUserEmail = email;
          _currentUserType = userType;
          
          // Save to local storage
          await _saveAuthData();
          
          _setLoading(false);
          notifyListeners();
          return true;
        }
      }

      // Login failed
      _setError('Invalid email or password');
      return false;
    } catch (e) {
      _setError('Login failed: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      _isAuthenticated = false;
      _currentUserEmail = null;
      _currentUserType = null;
      
      // Clear local storage
      await _clearAuthData();
      
      _setError(null);
      notifyListeners();
    } catch (e) {
      _setError('Logout failed: $e');
    }
  }

  /// Get user display name
  String? getCurrentUserName() {
    if (_currentUserType != null && _sampleUsers.containsKey(_currentUserType)) {
      return _sampleUsers[_currentUserType]!['name'];
    }
    return null;
  }

  /// Check if user has specific permission
  bool hasPermission(String permission) {
    if (!_isAuthenticated || _currentUserType == null) return false;

    switch (_currentUserType) {
      case 'owner':
        // Owner has all permissions
        return true;
      case 'admin':
        // Admin has most permissions but not owner-level
        return permission != 'manage_owners' && permission != 'delete_company';
      case 'driver':
        // Driver has limited permissions
        return permission == 'view_own_truck' || 
               permission == 'update_location' || 
               permission == 'view_schedule';
      default:
        return false;
    }
  }

  /// Get user dashboard title
  String getDashboardTitle() {
    switch (_currentUserType) {
      case 'driver':
        return 'Driver Dashboard';
      case 'admin':
        return 'Admin Dashboard';
      case 'owner':
        return 'Owner Dashboard';
      default:
        return 'Dashboard';
    }
  }

  /// Get user dashboard subtitle
  String getDashboardSubtitle() {
    switch (_currentUserType) {
      case 'driver':
        return 'Track your truck and manage deliveries';
      case 'admin':
        return 'Manage fleet operations and drivers';
      case 'owner':
        return 'Monitor business performance and analytics';
      default:
        return 'Welcome to Truck Tracker';
    }
  }

  /// Save authentication data to local storage
  Future<void> _saveAuthData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isAuthenticated', _isAuthenticated);
      await prefs.setString('userEmail', _currentUserEmail ?? '');
      await prefs.setString('userType', _currentUserType ?? '');
    } catch (e) {
      _setError('Failed to save session: $e');
    }
  }

  /// Clear authentication data from local storage
  Future<void> _clearAuthData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('isAuthenticated');
      await prefs.remove('userEmail');
      await prefs.remove('userType');
    } catch (e) {
      _setError('Failed to clear session: $e');
    }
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

  /// Check if user can access a specific feature
  bool canAccessFeature(String feature) {
    switch (feature) {
      case 'view_all_trucks':
        return _currentUserType == 'admin' || _currentUserType == 'owner';
      case 'manage_drivers':
        return _currentUserType == 'admin' || _currentUserType == 'owner';
      case 'view_analytics':
        return _currentUserType == 'owner';
      case 'edit_truck_details':
        return _currentUserType == 'admin' || _currentUserType == 'owner';
      case 'delete_trucks':
        return _currentUserType == 'owner';
      default:
        return false;
    }
  }
}
