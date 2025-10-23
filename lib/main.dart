import 'package:flutter/material.dart' hide MenuController;
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/auth/presentation/screens/splash_screen.dart';
import 'package:mini_pos_flutter/features/material/data/datasource/material_remote_data_source.dart';
import 'package:mini_pos_flutter/features/material/data/repositories/material_repository_impl.dart';
import 'package:mini_pos_flutter/features/material/presentation/controllers/material_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/network/api_client.dart';
import 'core/network/app_api.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/presentation/controllers/auth_controller.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/cart/presentation/controllers/cart_controller.dart';
import 'features/main/presentation/screens/main_screen.dart';
import 'features/menu/data/datasources/menu_remote_data_source.dart';
import 'features/menu/data/repositories/menu_repository_impl.dart';
import 'features/menu/domain/repositories/menu_repository.dart';
import 'features/menu/presentation/controllers/menu_controller.dart';
import 'features/order/data/repositories/order_repository_impl.dart';
import 'features/order/domain/repositories/order_repository.dart';
import 'features/order/presentation/controllers/order_controller.dart';
import 'core/utils/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final apiClient = ApiClient(prefs);
  final api = AppApi(apiClient);

  // Auth
  final authRepo = AuthRepositoryImpl(AuthRemoteDataSource(api), prefs);
  Get.put<AuthRepository>(authRepo);
  Get.put(AuthController(authRepo));

  // Cart
  final cartRepo = CartRepositoryImpl(prefs);
  Get.put(cartRepo);
  Get.put(CartController(cartRepo));

  // Menu
  final menuRepo = MenuRepositoryImpl(MenuRemoteDataSource(api));
  Get.put<MenuRepository>(menuRepo);
  Get.put(MenuController(menuRepo));

  // Order
  final orderRepo = OrderRepositoryImpl(api);
  Get.put<OrderRepository>(orderRepo);
  Get.put(OrderController(orderRepo));

  Get.put(MenuRemoteDataSource(api));
  Get.put(MaterialRemoteDataSource(api));
  final materialRepo = MaterialRepositoryImpl(MaterialRemoteDataSource(api));
  Get.put(materialRepo);
  Get.put(MaterialController(materialRepo));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.find<AuthController>().checkAuthStatus();
    });

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini POS',
      home: const SplashScreen(), 
      getPages: AppRoutes.routes,
    );
  }
}