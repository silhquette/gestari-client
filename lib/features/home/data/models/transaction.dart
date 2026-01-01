import 'package:hive/hive.dart';

part 'transaction.g.dart';

@HiveType(typeId: 1)
class TransactionModel extends HiveObject {
  @HiveField(0)
  final double total;

  @HiveField(1)
  final String createdAt;

  @HiveField(2)
  final String? message;

  @HiveField(3)
  final String? status;

  TransactionModel({
    required this.total,
    required this.createdAt,
    this.message,
    this.status,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    double parseTotal(dynamic value) {
      if (value == null) return 0.0;
      if (value is String) return double.tryParse(value) ?? 0.0;
      if (value is int) return value.toDouble();
      if (value is double) return value;
      return 0.0;
    }

    return TransactionModel(
      total: parseTotal(json['total'] ?? json['amount']),
      createdAt: json['created_at'] ?? json['createdAt'] ?? '',
      message: json['message'] != null ? json['message'] as String : null,
      status: json['status'] != null ? json['status'] as String : null,
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'total': total,
      'created_at': createdAt,
      'message': message,
      'status': status,
    };

    return data;
  }
}