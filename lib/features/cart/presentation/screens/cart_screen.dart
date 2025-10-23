import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/menu/presentation/screens/menu_screen.dart';
import '../controllers/cart_controller.dart';
import '../../../order/presentation/controllers/order_controller.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    final orderController = Get.find<OrderController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Obx(() {
        if (cartController.items.isEmpty) {
          return const Center(child: Text('Your cart is empty'));
        }
        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartController.items.length,
                itemBuilder: (context, index) {
                  final item = cartController.items[index];
                  return ListTile(
                    title: Text(item.menuName),
                    subtitle: Text('\$${item.price.toStringAsFixed(2)} x ${item.quantity}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => cartController.updateQuantity(item, item.quantity - 1),
                          icon: const Icon(Icons.remove),
                        ),
                        Text(item.quantity.toString()),
                        IconButton(
                          onPressed: () => cartController.updateQuantity(item, item.quantity + 1),
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () async {
                  final success = await orderController.createOrder(cartController.items);
                  if (success) {
                    cartController.clearCart();
                    Get.snackbar('Success', 'Order placed!');
                    Get.offNamedUntil('/main', (route) => false);
                  }
                },
                child: Text('Checkout (\$${cartController.total.toStringAsFixed(2)})'),
              ),
            ),
          ],
        );
      }),
    );
  }
}