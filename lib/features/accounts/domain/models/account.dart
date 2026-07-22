import 'package:equatable/equatable.dart';

class Account extends Equatable {
  final String id;
  final String name;
  final String type;
  final double balance;
  final DateTime createdAt;

  const Account({required this.id, required this.name, required this.type, required this.balance, required this.createdAt});

  Map<String, dynamic> toMap() => {'id': id, 'name': name, 'type': type, 'balance': balance, 'createdAt': createdAt.millisecondsSinceEpoch};
  factory Account.fromMap(Map<String, dynamic> map) => Account(id: map['id'], name: map['name'], type: map['type'], balance: map['balance'], createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']));
  @override
  List<Object?> get props => [id, name, type, balance, createdAt];
}
