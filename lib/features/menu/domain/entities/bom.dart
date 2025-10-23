import 'package:equatable/equatable.dart';
import 'package:mini_pos_flutter/features/material/domain/entities/material.dart' as M;

class Bom extends Equatable {
  final int id;
  final int menuId;
  final int materialId;
  final double quantity;
  final M.Material material;

  const Bom({
    required this.id,
    required this.menuId,
    required this.materialId,
    required this.quantity,
    required this.material,
  });

  factory Bom.fromJson(Map<String, dynamic> json) {
    return Bom(
      id: json['id'],
      menuId: json['menu_id'],
      materialId: json['material_id'],
      quantity: (json['quantity'] as num).toDouble(),
      material: M.Material.fromJson(json['material']),
    );
  }

  @override
  List<Object?> get props => [id, menuId, materialId, quantity];
}