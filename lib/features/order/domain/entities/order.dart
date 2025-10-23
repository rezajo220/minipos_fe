import 'package:equatable/equatable.dart';
import 'order_item.dart';

class Order extends Equatable {
  final int id;
  final int userId;
  final String status; // "pending", "completed"
  final DateTime createdAt;
  final List<OrderItem> items;

  const Order({
    required this.id,
    required this.userId,
    required this.status,
    required this.createdAt,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
  final List<dynamic> itemsJson = json['Items'] ?? []; 

  final items = itemsJson
      .map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
      .toList();

  return Order(
    id: json['id'],
    userId: json['user_id'],
    status: json['status'],
    createdAt: DateTime.parse(json['created_at']),
    items: items,
  );
}

  @override
  List<Object?> get props => [id, status, createdAt];
}