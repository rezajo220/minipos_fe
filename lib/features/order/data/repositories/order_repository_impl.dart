import 'package:dartz/dartz.dart' hide Order;
import 'package:dio/dio.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/app_api.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../../../cart/domain/entities/cart_item.dart';

class OrderRepositoryImpl implements OrderRepository {
  final AppApi _api;

  OrderRepositoryImpl(this._api);

  @override
  Future<Either<Failure, List<Order>>> getActiveOrders() async {
    try {
      final response = await _api.get('/api/orders?status=pending');
      final List<dynamic> ordersJson = response.data['data'] ?? [];

      final List<Order> orders = ordersJson
        .map((order) => Order.fromJson(order as Map<String, dynamic>))
        .toList();

      return Right(orders);
    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? e.response?.data['error'] ?? 'Failed to load orders'
          : 'Failed to load orders';
      return Left(ServerFailure(msg));
    }
  }

  @override
  Future<Either<Failure, void>> markAsCompleted(int orderId) async {
    try {
      await _api.put('/api/orders/$orderId/status', {'status': 'complete'});
      return const Right(null);
    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? e.response?.data['error'] ?? 'Failed to update order'
          : 'Failed to update order';
      return Left(ServerFailure(msg));
    }
  }

  Future<Either<Failure, void>> createOrder(List<CartItem> items) async {
    try {
      final orderItems = items.map((item) => {
            'menu_id': item.menuId,
            'quantity': item.quantity,
          }).toList();

      await _api.post('/api/orders', {'items': orderItems});
      return const Right(null);
    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? e.response?.data['error'] ?? 'Failed to place order'
          : 'Failed to place order';
      return Left(ServerFailure(msg));
    }
  }
}