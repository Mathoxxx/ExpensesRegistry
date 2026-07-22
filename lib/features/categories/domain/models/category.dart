import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final String id;
  final String name;
  final int color;
  final String icon;
  final DateTime createdAt;

  const Category({required this.id, required this.name, required this.color, required this.icon, required this.createdAt});

  Map<String, dynamic> toMap() => {'id': id, 'name': name, 'color': color, 'icon': icon, 'createdAt': createdAt.millisecondsSinceEpoch};
  factory Category.fromMap(Map<String, dynamic> map) => Category(id: map['id'], name: map['name'], color: map['color'], icon: map['icon'], createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']));
  @override
  List<Object?> get props => [id, name, color, icon, createdAt];
}
