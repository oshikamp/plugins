import 'dart:convert';

class User {
  final String id;
  final String name;
  final String password;
  final String? profilePicturePath;
  final DateTime registeredDate;
  final bool hasLicense;

  User({
    required this.id,
    required this.name,
    required this.password,
    this.profilePicturePath,
    required this.registeredDate,
    this.hasLicense = false,
  });

  User copyWith({
    String? id,
    String? name,
    String? password,
    String? profilePicturePath,
    DateTime? registeredDate,
    bool? hasLicense,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      password: password ?? this.password,
      profilePicturePath: profilePicturePath ?? this.profilePicturePath,
      registeredDate: registeredDate ?? this.registeredDate,
      hasLicense: hasLicense ?? this.hasLicense,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'password': password,
      'profilePicturePath': profilePicturePath,
      'registeredDate': registeredDate.toIso8601String(),
      'hasLicense': hasLicense,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      password: map['password'] ?? '',
      profilePicturePath: map['profilePicturePath'],
      registeredDate: DateTime.parse(map['registeredDate']),
      hasLicense: map['hasLicense'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) => User.fromMap(json.decode(source));
}
