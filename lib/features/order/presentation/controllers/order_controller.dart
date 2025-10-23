import 'package:get/get.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../../../cart/domain/entities/cart_item.dart';

class OrderController extends GetxController {
  final OrderRepository repository;
  final _orders = <Order>[].obs;
  final _isLoading = false.obs;

  OrderController(this.repository);

  List<Order> get orders => _orders;
  bool get isLoading => _isLoading.value;

  Future<void> fetchActiveOrders() async {
    if (_isLoading.value) return;

    _isLoading.value = true;
    final result = await repository.getActiveOrders();
    _isLoading.value = false;

    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (orders) {
        _orders.assignAll(orders);
      },
    );
  }

  Future<void> markAsCompleted(int orderId) async {
    final result = await repository.markAsCompleted(orderId);
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (success) {
        // Refresh list
        fetchActiveOrders();
        Get.snackbar('Success', 'Order marked as completed');
      },
    );
  }

  Future<bool> createOrder(List<CartItem> items) async {
  final result = await repository.createOrder(items);
  return result.fold(
    (failure) {
      Get.snackbar('Error', failure.message);
      return false;
    },
    (success) => true,
  );
}
}