class UserModel {
  final String name;
  final String password;
  final String? profilePicture;
  final DateTime registeredDate;

  UserModel({
    required this.name,
    required this.password,
    this.profilePicture,
    required this.registeredDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'password': password,
      'profilePicture': profilePicture,
      'registeredDate': registeredDate.toIso8601String(),
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] as String,
      password: json['password'] as String,
      profilePicture: json['profilePicture'] as String?,
      registeredDate: DateTime.parse(json['registeredDate'] as String),
    );
  }
}
