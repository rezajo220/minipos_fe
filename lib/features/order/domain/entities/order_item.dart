import 'package:equatable/equatable.dart';

class OrderItem extends Equatable {
  final int id;
  final int orderId;
  final int menuId;
  final int quantity;
  final String menuName;  
  final double menuPrice;

  const OrderItem({
    required this.id,
    required this.orderId,
    required this.menuId,
    required this.quantity,
    required this.menuName,
    required this.menuPrice,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    final menuJson = json['menu'] as Map<String, dynamic>;
    return OrderItem(
      id: json['id'],
      orderId: json['order_id'],
      menuId: json['menu_id'],
      quantity: json['quantity'],
      menuName: menuJson?['name'] ?? 'Unknown Item',
      menuPrice: (menuJson?['price'] as num?)?.toDouble() ?? 0.0,
    );
  }

  @override
  List<Object?> get props => [id, orderId, menuId, quantity];
}