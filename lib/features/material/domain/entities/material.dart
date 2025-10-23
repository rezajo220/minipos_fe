import 'package:equatable/equatable.dart';

class Material extends Equatable {
  final int id; 
  final String name;
  final double stock;
  final String unit;

  const Material({
    required this.id,
    required this.name,
    required this.stock,
    required this.unit,
  });

  factory Material.fromJson(Map<String, dynamic> json) {
    return Material(
      id: json['id'],
      name: json['name'],
      stock: (json['stock'] as num).toDouble(),
      unit: json['unit'],
    );
  }

  @override
  List<Object?> get props => [id, name, stock, unit];
}