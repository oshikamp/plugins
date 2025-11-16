class PaymentModel {
  final String id;
  final double amount;
  final DateTime date;
  final String status;
  final String? scooterId;

  PaymentModel({
    required this.id,
    required this.amount,
    required this.date,
    required this.status,
    this.scooterId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'date': date.toIso8601String(),
      'status': status,
      'scooterId': scooterId,
    };
  }

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      status: json['status'] as String,
      scooterId: json['scooterId'] as String?,
    );
  }
}
