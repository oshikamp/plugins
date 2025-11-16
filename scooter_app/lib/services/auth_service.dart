import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';

class AuthService {
  static const String _usersKey = 'users';
  static const String _currentUserKey = 'currentUser';

  final uuid = const Uuid();

  // Register a new user
  Future<Map<String, dynamic>> register({
    required String name,
    required String password,
    String? profilePicturePath,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get existing users
      final usersJson = prefs.getString(_usersKey);
      List<User> users = [];

      if (usersJson != null) {
        final List<dynamic> usersList = json.decode(usersJson);
        users = usersList.map((u) => User.fromMap(u)).toList();
      }

      // Check if user with same name already exists
      final existingUser = users.where((u) => u.name == name).firstOrNull;
      if (existingUser != null) {
        return {
          'success': false,
          'message': 'User with this name already exists'
        };
      }

      // Create new user
      final newUser = User(
        id: uuid.v4(),
        name: name,
        password: password,
        profilePicturePath: profilePicturePath,
        registeredDate: DateTime.now(),
        hasLicense: false,
      );

      users.add(newUser);

      // Save users
      final usersListJson =
          json.encode(users.map((u) => u.toMap()).toList());
      await prefs.setString(_usersKey, usersListJson);

      // Set as current user
      await prefs.setString(_currentUserKey, newUser.toJson());

      return {
        'success': true,
        'message': 'Registration successful',
        'user': newUser
      };
    } catch (e) {
      return {'success': false, 'message': 'Registration failed: $e'};
    }
  }

  // Login user
  Future<Map<String, dynamic>> login({
    required String name,
    required String password,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get existing users
      final usersJson = prefs.getString(_usersKey);
      if (usersJson == null) {
        return {'success': false, 'message': 'No users found. Please register first.'};
      }

      final List<dynamic> usersList = json.decode(usersJson);
      final users = usersList.map((u) => User.fromMap(u)).toList();

      // Find user with matching credentials
      final user = users.where((u) => u.name == name && u.password == password).firstOrNull;

      if (user == null) {
        return {'success': false, 'message': 'Invalid credentials'};
      }

      // Set as current user
      await prefs.setString(_currentUserKey, user.toJson());

      return {'success': true, 'message': 'Login successful', 'user': user};
    } catch (e) {
      return {'success': false, 'message': 'Login failed: $e'};
    }
  }

  // Get current logged in user
  Future<User?> getCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_currentUserKey);

      if (userJson != null) {
        return User.fromJson(userJson);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Logout user
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  // Update user
  Future<bool> updateUser(User user) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Update in users list
      final usersJson = prefs.getString(_usersKey);
      if (usersJson != null) {
        final List<dynamic> usersList = json.decode(usersJson);
        final users = usersList.map((u) => User.fromMap(u)).toList();

        final index = users.indexWhere((u) => u.id == user.id);
        if (index != -1) {
          users[index] = user;
          final usersListJson =
              json.encode(users.map((u) => u.toMap()).toList());
          await prefs.setString(_usersKey, usersListJson);
        }
      }

      // Update current user
      await prefs.setString(_currentUserKey, user.toJson());
      return true;
    } catch (e) {
      return false;
    }
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final user = await getCurrentUser();
    return user != null;
  }
}
