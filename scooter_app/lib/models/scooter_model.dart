import 'dart:convert';

class Scooter {
  final String id;
  final String name;
  final String batteryLevel;
  final bool isAvailable;
  final double? latitude;
  final double? longitude;
  final String? address;

  Scooter({
    required this.id,
    required this.name,
    required this.batteryLevel,
    required this.isAvailable,
    this.latitude,
    this.longitude,
    this.address,
  });

  Scooter copyWith({
    String? id,
    String? name,
    String? batteryLevel,
    bool? isAvailable,
    double? latitude,
    double? longitude,
    String? address,
  }) {
    return Scooter(
      id: id ?? this.id,
      name: name ?? this.name,
      batteryLevel: batteryLevel ?? this.batteryLevel,
      isAvailable: isAvailable ?? this.isAvailable,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'batteryLevel': batteryLevel,
      'isAvailable': isAvailable,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
    };
  }

  factory Scooter.fromMap(Map<String, dynamic> map) {
    return Scooter(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      batteryLevel: map['batteryLevel'] ?? '0%',
      isAvailable: map['isAvailable'] ?? false,
      latitude: map['latitude']?.toDouble(),
      longitude: map['longitude']?.toDouble(),
      address: map['address'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Scooter.fromJson(String source) =>
      Scooter.fromMap(json.decode(source));
}
