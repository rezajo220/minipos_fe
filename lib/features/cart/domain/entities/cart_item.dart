import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final int menuId;
  final String menuName;
  final double price;
  final int quantity;

  const CartItem({
    required this.menuId,
    required this.menuName,
    required this.price,
    required this.quantity,
  });

  CartItem copyWith({int? quantity}) {
    return CartItem(
      menuId: menuId,
      menuName: menuName,
      price: price,
      quantity: quantity ?? this.quantity,
    );
  }

  double get total => price * quantity;

  Map<String, dynamic> toJson() => {
        'menuId': menuId,
        'menuName': menuName,
        'price': price,
        'quantity': quantity,
      };

  static CartItem fromJson(Map<String, dynamic> json) => CartItem(
        menuId: json['menuId'],
        menuName: json['menuName'],
        price: (json['price'] as num).toDouble(),
        quantity: json['quantity'],
      );

  @override
  List<Object?> get props => [menuId, quantity];
}