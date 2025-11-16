import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'Smart E-Scooter';
  static const String appVersion = '1.0.0';

  // Payment Constants
  static const double ridePrice = 100.0;
  static const String currency = 'LKR';
  static const String currencySymbol = 'Rs.';

  // Scooter Constants
  static const int maxSpeed = 25; // km/h
  static const int searchRadius = 5; // km

  // Colors
  static const Color primaryColor = Color(0xFF1976D2);
  static const Color secondaryColor = Color(0xFF7B1FA2);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color warningColor = Color(0xFFFF9800);
  static const Color errorColor = Color(0xFFF44336);

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 600);
  static const Duration longAnimation = Duration(milliseconds: 1000);

  // Padding & Spacing
  static const double smallPadding = 8.0;
  static const double mediumPadding = 16.0;
  static const double largePadding = 24.0;

  // Border Radius
  static const double smallRadius = 8.0;
  static const double mediumRadius = 12.0;
  static const double largeRadius = 20.0;
}
