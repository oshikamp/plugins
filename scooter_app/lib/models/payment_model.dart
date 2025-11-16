import 'dart:convert';

class Payment {
  final String id;
  final String userId;
  final double amount;
  final String currency;
  final DateTime paymentDate;
  final String status; // 'pending', 'successful', 'failed'
  final String? scooterId;
  final String? rideId;

  Payment({
    required this.id,
    required this.userId,
    required this.amount,
    this.currency = 'LKR',
    required this.paymentDate,
    required this.status,
    this.scooterId,
    this.rideId,
  });

  Payment copyWith({
    String? id,
    String? userId,
    double? amount,
    String? currency,
    DateTime? paymentDate,
    String? status,
    String? scooterId,
    String? rideId,
  }) {
    return Payment(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      paymentDate: paymentDate ?? this.paymentDate,
      status: status ?? this.status,
      scooterId: scooterId ?? this.scooterId,
      rideId: rideId ?? this.rideId,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'amount': amount,
      'currency': currency,
      'paymentDate': paymentDate.toIso8601String(),
      'status': status,
      'scooterId': scooterId,
      'rideId': rideId,
    };
  }

  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      amount: map['amount']?.toDouble() ?? 0.0,
      currency: map['currency'] ?? 'LKR',
      paymentDate: DateTime.parse(map['paymentDate']),
      status: map['status'] ?? 'pending',
      scooterId: map['scooterId'],
      rideId: map['rideId'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Payment.fromJson(String source) =>
      Payment.fromMap(json.decode(source));
}
