import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/main/presentation/screens/main_screen.dart';
import 'package:mini_pos_flutter/features/material/presentation/screens/material_table_screen.dart';
import 'package:mini_pos_flutter/features/order/presentation/screens/order_list_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/menu/presentation/screens/menu_screen.dart';
import '../../features/cart/presentation/screens/cart_screen.dart';

class AppRoutes {
  static final routes = [
    GetPage(name: '/login', page: () =>  LoginScreen()),
    GetPage(name: '/register', page: () =>  RegisterScreen()),
    GetPage(name: '/main', page: () => const MainScreen()),
    GetPage(name: '/admin/materials', page: () => const MaterialTableScreen()),
// GetPage(name: '/admin/menus', page: () => const MenuTableScreen()),
  ];
}