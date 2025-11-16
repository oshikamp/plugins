import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/payment_model.dart';

class PaymentService {
  static const String _paymentsKey = 'payments';
  final uuid = const Uuid();

  // Create a new payment
  Future<Map<String, dynamic>> createPayment({
    required String userId,
    required double amount,
    String? scooterId,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get existing payments
      final paymentsJson = prefs.getString(_paymentsKey);
      List<Payment> payments = [];

      if (paymentsJson != null) {
        final List<dynamic> paymentsList = json.decode(paymentsJson);
        payments = paymentsList.map((p) => Payment.fromMap(p)).toList();
      }

      // Create new payment
      final newPayment = Payment(
        id: uuid.v4(),
        userId: userId,
        amount: amount,
        currency: 'LKR',
        paymentDate: DateTime.now(),
        status: 'pending',
        scooterId: scooterId,
        rideId: uuid.v4(),
      );

      payments.add(newPayment);

      // Save payments
      final paymentsListJson =
          json.encode(payments.map((p) => p.toMap()).toList());
      await prefs.setString(_paymentsKey, paymentsListJson);

      return {
        'success': true,
        'message': 'Payment initiated',
        'payment': newPayment
      };
    } catch (e) {
      return {'success': false, 'message': 'Payment creation failed: $e'};
    }
  }

  // Process payment (simulate payment processing)
  Future<Map<String, dynamic>> processPayment(String paymentId) async {
    try {
      await Future.delayed(const Duration(seconds: 2)); // Simulate processing

      final prefs = await SharedPreferences.getInstance();
      final paymentsJson = prefs.getString(_paymentsKey);

      if (paymentsJson == null) {
        return {'success': false, 'message': 'Payment not found'};
      }

      final List<dynamic> paymentsList = json.decode(paymentsJson);
      final payments = paymentsList.map((p) => Payment.fromMap(p)).toList();

      final paymentIndex = payments.indexWhere((p) => p.id == paymentId);
      if (paymentIndex == -1) {
        return {'success': false, 'message': 'Payment not found'};
      }

      // Update payment status to successful
      payments[paymentIndex] = payments[paymentIndex].copyWith(
        status: 'successful',
        paymentDate: DateTime.now(),
      );

      // Save updated payments
      final paymentsListJson =
          json.encode(payments.map((p) => p.toMap()).toList());
      await prefs.setString(_paymentsKey, paymentsListJson);

      return {
        'success': true,
        'message': 'Payment successful',
        'payment': payments[paymentIndex]
      };
    } catch (e) {
      return {'success': false, 'message': 'Payment processing failed: $e'};
    }
  }

  // Get user's payment history
  Future<List<Payment>> getUserPayments(String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final paymentsJson = prefs.getString(_paymentsKey);

      if (paymentsJson == null) {
        return [];
      }

      final List<dynamic> paymentsList = json.decode(paymentsJson);
      final payments = paymentsList.map((p) => Payment.fromMap(p)).toList();

      // Filter payments for the user and sort by date (newest first)
      final userPayments = payments.where((p) => p.userId == userId).toList();
      userPayments.sort((a, b) => b.paymentDate.compareTo(a.paymentDate));

      return userPayments;
    } catch (e) {
      return [];
    }
  }

  // Get all payments
  Future<List<Payment>> getAllPayments() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final paymentsJson = prefs.getString(_paymentsKey);

      if (paymentsJson == null) {
        return [];
      }

      final List<dynamic> paymentsList = json.decode(paymentsJson);
      final payments = paymentsList.map((p) => Payment.fromMap(p)).toList();

      payments.sort((a, b) => b.paymentDate.compareTo(a.paymentDate));
      return payments;
    } catch (e) {
      return [];
    }
  }
}
