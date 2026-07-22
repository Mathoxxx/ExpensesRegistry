import 'package:equatable/equatable.dart';

enum TransactionType { income, expense }

class AppTransaction extends Equatable {
  final String id;
  final double amount;
  final DateTime date;
  final String? description;
  final String? categoryId; 
  final String accountId;
  final TransactionType type;
  final DateTime createdAt;

  const AppTransaction({required this.id, required this.amount, required this.date, this.description, this.categoryId, required this.accountId, required this.type, required this.createdAt});

  Map<String, dynamic> toMap() => {'id': id, 'amount': amount, 'date': date.millisecondsSinceEpoch, 'description': description, 'categoryId': categoryId, 'accountId': accountId, 'createdAt': createdAt.millisecondsSinceEpoch};
  factory AppTransaction.fromMap(Map<String, dynamic> map, TransactionType type) => AppTransaction(id: map['id'], amount: map['amount'], date: DateTime.fromMillisecondsSinceEpoch(map['date']), description: map['description'], categoryId: map['categoryId'], accountId: map['accountId'], type: type, createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']));
  @override
  List<Object?> get props => [id, amount, date, description, categoryId, accountId, type, createdAt];
}
