import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryLight = Color(0xFF64B5F6);
  static const Color primaryDark = Color(0xFF1976D2);
  
  // Status colors
  static const Color active = Color(0xFF4CAF50);
  static const Color maintenance = Color(0xFFFF9800);
  static const Color offline = Color(0xFFF44336);
  static const Color warning = Color(0xFFFFC107);
  
  // Background colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFFFF);
  
  // Text colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
}

class AppDimensions {
  // Padding and margins
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  // Border radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  
  // Card elevation
  static const double elevationSmall = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationLarge = 8.0;
}

class AppStrings {
  // App title
  static const String appTitle = 'Truck Tracker';
  
  // Status labels
  static const String statusActive = 'Active';
  static const String statusMaintenance = 'Maintenance';
  static const String statusOffline = 'Offline';
  
  // Filter labels
  static const String filterAll = 'All';
  static const String filterActive = 'Active';
  static const String filterMaintenance = 'Maintenance';
  static const String filterOffline = 'Offline';
  
  // Common labels
  static const String licensePlate = 'License';
  static const String driver = 'Driver';
  static const String location = 'Location';
  static const String speed = 'Speed';
  static const String fuelLevel = 'Fuel Level';
  static const String lastUpdated = 'Last Updated';
  
  // Messages
  static const String noTrucksFound = 'No trucks found';
  static const String locationUnavailable = 'Location unavailable';
  static const String addTruckComingSoon = 'Add Truck feature coming soon!';
  static const String mapViewComingSoon = 'Map view coming soon!';
  
  // Errors
  static const String errorTitle = 'Error';
  static const String retryButton = 'Retry';
}

class AppIcons {
  // Navigation icons
  static const IconData home = Icons.home;
  static const IconData map = Icons.map;
  static const IconData add = Icons.add;
  static const IconData refresh = Icons.refresh;
  
  // Status icons
  static const IconData truck = Icons.local_shipping;
  static const IconData person = Icons.person;
  static const IconData location = Icons.location_on;
  static const IconData speed = Icons.speed;
  static const IconData fuel = Icons.local_gas_station;
  static const IconData time = Icons.access_time;
  
  // Action icons
  static const IconData edit = Icons.edit;
  static const IconData delete = Icons.delete;
  static const IconData call = Icons.call;
  static const IconData message = Icons.message;
}
