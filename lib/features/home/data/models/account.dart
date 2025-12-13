class AccountModel {
  final int number;
  final String name;
  final String? job;
  final String? phone;
  final String? address;
  final double initialBalance;
  final double currentBalance;
  final String createdAt;
  final String? updatedAt;

  AccountModel({
    required this.number,
    required this.name,
    required this.job,
    required this.phone,
    required this.address,
    required this.initialBalance,
    required this.createdAt,
    this.updatedAt,
    required this.currentBalance,
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      number: json['number'],
      name: json['name'],
      job: json['job'],
      phone: json['phone'],
      address: json['address'],
      initialBalance: json['initial_balance'] is String ? double.parse(json['initial_balance']) : json['initial_balance'] ?? 0.00,
      currentBalance: json['current_balance'] is String ? double.parse(json['current_balance']) : json['current_balance'] ?? 0.00,
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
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
    };
  }
}