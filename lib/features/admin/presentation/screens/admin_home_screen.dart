import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/auth/presentation/controllers/auth_controller.dart';
import 'package:mini_pos_flutter/features/material/presentation/screens/material_table_screen.dart';
import 'package:mini_pos_flutter/features/menu/presentation/screens/menu_table_screen.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authController.logout(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildAdminCard(
            title: 'Manage Materials',
            icon: Icons.inventory_2,
            onTap: () => Get.to(() => const MaterialTableScreen()),
          ),
          _buildAdminCard(
            title: 'Manage Menus',
            icon: Icons.restaurant_menu,
            onTap: () => Get.to(() => const MenuTableScreen()),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}