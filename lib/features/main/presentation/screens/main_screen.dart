import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../menu/presentation/screens/menu_screen.dart';
import '../../../cart/presentation/screens/cart_screen.dart';
import '../../../order/presentation/screens/order_list_screen.dart';
import '../../../auth/presentation/screens/profile_screen.dart';
import '../../../admin/presentation/screens/admin_home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final user = authController.currentUser;
    final isStaff = user != null && (user.role == 'cashier' || user.role == 'admin');
    final isAdmin = user?.role == 'admin';

    List<Widget> screens;
    List<BottomNavigationBarItem> items;

    if (isAdmin) {
      screens = [
        const MenuScreen(),
        const CartScreen(),
        const OrderListScreen(),
        const AdminHomeScreen(),
      ];
      items = const [
        BottomNavigationBarItem(icon: Icon(Icons.food_bank), label: 'Menu'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
        BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Orders'),
        BottomNavigationBarItem(icon: Icon(Icons.admin_panel_settings), label: 'Admin'),
      ];
    } else if (isStaff) {
      screens = [
        const MenuScreen(),
        const CartScreen(),
        const OrderListScreen(),
        const ProfileScreen(),
      ];
      items = const [
        BottomNavigationBarItem(icon: Icon(Icons.food_bank), label: 'Menu'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
        BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Orders'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ];
    } else {
      screens = [
        const MenuScreen(),
        const CartScreen(),
        const ProfileScreen(),
      ];
      items = const [
        BottomNavigationBarItem(icon: Icon(Icons.food_bank), label: 'Menu'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ];
    }

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: items,
      ),
    );
  }
}