import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/payment_model.dart';

class StorageService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // User operations
  static Future<bool> saveUser(UserModel user) async {
    final userJson = jsonEncode(user.toJson());
    return await _prefs.setString('current_user', userJson);
  }

  static UserModel? getCurrentUser() {
    final userJson = _prefs.getString('current_user');
    if (userJson == null) return null;
    return UserModel.fromJson(jsonDecode(userJson));
  }

  static Future<bool> logout() async {
    return await _prefs.remove('current_user');
  }

  static bool isLoggedIn() {
    return _prefs.containsKey('current_user');
  }

  // Payment history operations
  static Future<bool> addPayment(PaymentModel payment) async {
    final payments = getPaymentHistory();
    payments.add(payment);
    final paymentsJson = jsonEncode(payments.map((p) => p.toJson()).toList());
    return await _prefs.setString('payment_history', paymentsJson);
  }

  static List<PaymentModel> getPaymentHistory() {
    final paymentsJson = _prefs.getString('payment_history');
    if (paymentsJson == null) return [];
    
    final List<dynamic> decoded = jsonDecode(paymentsJson);
    return decoded.map((json) => PaymentModel.fromJson(json)).toList();
  }

  // Registered users (for login validation)
  static Future<bool> registerUser(UserModel user) async {
    final users = getRegisteredUsers();
    
    // Check if user already exists
    if (users.any((u) => u.name.toLowerCase() == user.name.toLowerCase())) {
      return false;
    }
    
    users.add(user);
    final usersJson = jsonEncode(users.map((u) => u.toJson()).toList());
    await _prefs.setString('registered_users', usersJson);
    return true;
  }

  static List<UserModel> getRegisteredUsers() {
    final usersJson = _prefs.getString('registered_users');
    if (usersJson == null) return [];
    
    final List<dynamic> decoded = jsonDecode(usersJson);
    return decoded.map((json) => UserModel.fromJson(json)).toList();
  }

  static UserModel? validateLogin(String name, String password) {
    final users = getRegisteredUsers();
    try {
      return users.firstWhere(
        (u) => u.name.toLowerCase() == name.toLowerCase() && u.password == password,
      );
    } catch (e) {
      return null;
    }
  }
}
