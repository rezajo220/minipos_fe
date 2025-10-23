import 'package:get/get.dart';
import '../../domain/entities/cart_item.dart';
import '../../data/repositories/cart_repository_impl.dart';

class CartController extends GetxController {
  final CartRepositoryImpl repository;
  final RxList<CartItem> _items = <CartItem>[].obs;

  CartController(this.repository);

  List<CartItem> get items => _items;
  double get total => _items.fold(0, (sum, item) => sum + item.total);

  @override
  void onInit() {
    loadCart();
    super.onInit();
  }

  Future<void> loadCart() async {
    _items.assignAll(await repository.getCart());
  }

  void addToCart(CartItem item) {
    final existing = _items.firstWhereOrNull((e) => e.menuId == item.menuId);
    if (existing != null) {
      _items[_items.indexOf(existing)] = existing.copyWith(
        quantity: existing.quantity + item.quantity,
      );
    } else {
      _items.add(item);
    }
    saveCart();
  }

  void updateQuantity(CartItem item, int quantity) {
    if (quantity <= 0) {
      _items.remove(item);
    } else {
      _items[_items.indexOf(item)] = item.copyWith(quantity: quantity);
    }
    saveCart();
  }

  void clearCart() {
    _items.clear();
    saveCart();
  }

  Future<void> saveCart() async {
    await repository.saveCart(_items.toList());
  }
}