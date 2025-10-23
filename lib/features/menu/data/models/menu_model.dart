import '../../domain/entities/menu.dart';

class MenuModel {
  final int id;
  final String name;
  final String description;
  final double price;

  MenuModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
  });

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
    );
  }

  Menu toEntity() => Menu(
        id: id,
        name: name,
        description: description,
        price: price, bom: [],
      );
}