import 'package:flutter/material.dart' hide MenuController;
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/cart/domain/entities/cart_item.dart';
import '../../../cart/presentation/controllers/cart_controller.dart';
import '../controllers/menu_controller.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuController = Get.find<MenuController>();
    final cartController = Get.find<CartController>();

    if (menuController.menus.isEmpty && !menuController.isLoading) {
      menuController.fetchMenus();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        actions: [
          Obx(() => Badge(
                label: Text(cartController.items.length.toString()),
                child: IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () => Get.toNamed('/cart'),
                ),
              )),
        ],
      ),
      body: Obx(() {
        if (menuController.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (menuController.menus.isEmpty) {
          return const Center(child: Text('No menus available'));
        }
        return GridView.builder(
          padding: const EdgeInsets.all(8),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.8,
          ),
          itemCount: menuController.menus.length,
          itemBuilder: (context, index) {
            final menu = menuController.menus[index];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      menu.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text('\$${menu.price.toStringAsFixed(2)}'),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        textStyle: const TextStyle(fontSize: 12),
                      ),
                      onPressed: () {
                        cartController.addToCart(
                          CartItem(
                            menuId: menu.id,
                            menuName: menu.name,
                            price: menu.price,
                            quantity: 1,
                          ),
                        );
                        Get.snackbar('Added', '${menu.name} added to cart');
                      },
                      child: const Text('Add to Cart'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}