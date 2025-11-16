import 'dart:async';
import 'dart:math';
import '../models/scooter_model.dart';

class ScooterService {
  // Simulate finding nearby scooters
  Future<List<Scooter>> findNearbyScooters() async {
    await Future.delayed(const Duration(seconds: 2)); // Simulate search

    // Generate mock scooters for demo
    return [
      Scooter(
        id: 'scooter_001',
        name: 'Thunder Bolt #001',
        batteryLevel: '85%',
        isAvailable: true,
        latitude: 6.9271,
        longitude: 79.8612,
        address: 'Near University Gate',
      ),
      Scooter(
        id: 'scooter_002',
        name: 'Lightning #002',
        batteryLevel: '92%',
        isAvailable: true,
        latitude: 6.9280,
        longitude: 79.8620,
        address: 'Campus Parking Lot',
      ),
      Scooter(
        id: 'scooter_003',
        name: 'Flash #003',
        batteryLevel: '68%',
        isAvailable: true,
        latitude: 6.9265,
        longitude: 79.8605,
        address: 'Library Building',
      ),
    ];
  }

  // Connect to a specific scooter (simulate Bluetooth connection)
  Future<Map<String, dynamic>> connectToScooter(String scooterId) async {
    try {
      await Future.delayed(const Duration(seconds: 3)); // Simulate connection

      // Simulate random connection success/failure
      final random = Random();
      final success = random.nextBool() && random.nextBool(); // ~75% success rate

      if (success) {
        return {
          'success': true,
          'message': 'Successfully connected to scooter',
          'scooterId': scooterId,
        };
      } else {
        return {
          'success': false,
          'message': 'Failed to connect. Please try again.',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Connection error: $e',
      };
    }
  }

  // Unlock scooter
  Future<Map<String, dynamic>> unlockScooter(String scooterId) async {
    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate unlocking

      return {
        'success': true,
        'message': 'Scooter unlocked! Enjoy your ride.',
        'scooterId': scooterId,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Failed to unlock scooter: $e',
      };
    }
  }

  // Get scooter details
  Future<Scooter?> getScooterDetails(String scooterId) async {
    final scooters = await findNearbyScooters();
    return scooters.where((s) => s.id == scooterId).firstOrNull;
  }
}
