import 'package:equatable/equatable.dart';
import 'package:mini_pos_flutter/features/menu/domain/entities/bom.dart';

class Menu extends Equatable {
  final int id;
  final String name;
  final String description;
  final double price;
  final List<Bom> bom;

  const Menu({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.bom,
  });

  factory Menu.fromJson(Map<String, dynamic> json) {
    final bomList = (json['bom'] as List?)
        ?.map((b) => Bom.fromJson(b as Map<String, dynamic>))
        .toList() ?? [];

    return Menu(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
      bom: bomList,
    );
  }

  @override
  List<Object?> get props => [id, name, price];
}