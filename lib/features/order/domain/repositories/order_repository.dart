import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/error/failure.dart';
import '../entities/order.dart';
import '../../../cart/domain/entities/cart_item.dart';

abstract class OrderRepository {
  Future<Either<Failure, List<Order>>> getActiveOrders();
  Future<Either<Failure, void>> markAsCompleted(int orderId);
  Future<Either<Failure, void>> createOrder(List<CartItem> items);
}