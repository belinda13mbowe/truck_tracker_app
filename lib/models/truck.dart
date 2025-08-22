class Truck {
  final String id;
  final String name;
  final String licensePlate;
  final String driverName;
  final String driverPhone;
  final double latitude;
  final double longitude;
  final String status; // 'active', 'inactive', 'maintenance', 'offline'
  final DateTime lastUpdated;
  final double? speed; // in km/h
  final double? fuelLevel; // percentage
  final String? currentLocation; // address

  Truck({
    required this.id,
    required this.name,
    required this.licensePlate,
    required this.driverName,
    required this.driverPhone,
    required this.latitude,
    required this.longitude,
    required this.status,
    required this.lastUpdated,
    this.speed,
    this.fuelLevel,
    this.currentLocation,
  });

  factory Truck.fromJson(Map<String, dynamic> json) {
    return Truck(
      id: json['id'],
      name: json['name'],
      licensePlate: json['licensePlate'],
      driverName: json['driverName'],
      driverPhone: json['driverPhone'],
      latitude: json['latitude']?.toDouble() ?? 0.0,
      longitude: json['longitude']?.toDouble() ?? 0.0,
      status: json['status'] ?? 'offline',
      lastUpdated: DateTime.parse(json['lastUpdated']),
      speed: json['speed']?.toDouble(),
      fuelLevel: json['fuelLevel']?.toDouble(),
      currentLocation: json['currentLocation'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'licensePlate': licensePlate,
      'driverName': driverName,
      'driverPhone': driverPhone,
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'lastUpdated': lastUpdated.toIso8601String(),
      'speed': speed,
      'fuelLevel': fuelLevel,
      'currentLocation': currentLocation,
    };
  }

  Truck copyWith({
    String? id,
    String? name,
    String? licensePlate,
    String? driverName,
    String? driverPhone,
    double? latitude,
    double? longitude,
    String? status,
    DateTime? lastUpdated,
    double? speed,
    double? fuelLevel,
    String? currentLocation,
  }) {
    return Truck(
      id: id ?? this.id,
      name: name ?? this.name,
      licensePlate: licensePlate ?? this.licensePlate,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      speed: speed ?? this.speed,
      fuelLevel: fuelLevel ?? this.fuelLevel,
      currentLocation: currentLocation ?? this.currentLocation,
    );
  }
}
