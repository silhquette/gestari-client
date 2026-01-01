import 'package:gestari_client/features/home/data/models/transaction.dart';
import 'package:hive/hive.dart';

part 'account.g.dart';

@HiveType(typeId: 0)
class AccountModel extends HiveObject {
  @HiveField(0)
  final int number;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String? job;

  @HiveField(3)
  final String? phone;

  @HiveField(4)
  final String? address;

  @HiveField(5)
  final double initialBalance;

  @HiveField(6)
  final double currentBalance;

  @HiveField(7)
  final String createdAt;

  @HiveField(8)
  final String? updatedAt;

  @HiveField(9)
  final List<TransactionModel> transactions;

  @HiveField(10)
  final DateTime? fetchedAt;

  AccountModel({
    required this.number,
    required this.name,
    required this.job,
    required this.phone,
    required this.address,
    required this.initialBalance,
    required this.createdAt,
    this.updatedAt,
    this.fetchedAt,
    required this.currentBalance,
    List<TransactionModel>? transactions,
  }) : transactions = transactions ?? [];

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      fetchedAt: DateTime.now(),
      number: json['number'],
      name: json['name'],
      job: json['job'],
      phone: json['phone'],
      address: json['address'],
      initialBalance: json['initial_balance'] is String ? double.parse(json['initial_balance']) : json['initial_balance'] ?? 0.00,
      currentBalance: json['current_balance'] is String ? double.parse(json['current_balance']) : json['current_balance'] ?? 0.00,
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      transactions: json['transactions'] != null
        ? (json['transactions'] as List)
          .map((x) => TransactionModel.fromJson(Map<String, dynamic>.from(x)))
          .toList()
        : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'name': name,
      'job': job,
      'phone': phone,
      'address': address,
      'initial_balance': initialBalance,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'current_balance': currentBalance,
      'fetched_at': fetchedAt?.toIso8601String(),
      'transactions': transactions.map((transaction) => transaction.toJson()).toList(),
    };
  }
}