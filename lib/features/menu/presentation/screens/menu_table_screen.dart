import 'package:flutter/material.dart' hide MenuController;
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/menu/domain/entities/menu.dart';
import 'package:mini_pos_flutter/features/menu/presentation/screens/menu_form_dialog.dart';
import '../controllers/menu_controller.dart';

class MenuTableScreen extends StatefulWidget {
  const MenuTableScreen({super.key});

  @override
  State<MenuTableScreen> createState() => _MenuTableScreenState();
}

class _MenuTableScreenState extends State<MenuTableScreen> {
  late final MenuController _controller;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller = Get.find<MenuController>();

    // ✅ Schedule fetch after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.fetchMenus();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _refreshMenus() async {
    await _controller.fetchMenus();
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menus'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showMenuForm(),
          ),
        ],
      ),
      body: Obx(() {
        if (_controller.isLoading && _controller.menus.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: _refreshMenus,
          child: _controller.menus.isEmpty
              ? const Center(child: Text('No menus found'))
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('ID')),
                      DataColumn(label: Text('Name')),
                      DataColumn(label: Text('Price')),
                      DataColumn(label: Text('Description')),
                      DataColumn(label: Text('Actions')),
                    ],
                    rows: _controller.menus.map((menu) {
                      return DataRow(
                        cells: [
                          DataCell(Text(menu.id.toString())),
                          DataCell(Text(menu.name)),
                          DataCell(Text('\$${menu.price.toStringAsFixed(2)}')),
                          DataCell(Text(menu.description.length > 20
                              ? '${menu.description.substring(0, 20)}...'
                              : menu.description)),
                          DataCell(Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => _showMenuForm(menu: menu),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _confirmDelete(menu.id),
                              ),
                            ],
                          )),
                        ],
                      );
                    }).toList(),
                  ),
                ),
        );
      }),
    );
  }

  void _showMenuForm({Menu? menu}) {
    Get.dialog(
      MenuFormDialog(
        menu: menu,
        onSave: ({
          required String name,
          required String description,
          required double price,
          required List<Map<String, dynamic>> bom,
        }) async {
          if (menu == null) {
            await _controller.createMenu(
              name: name,
              description: description,
              price: price,
              bom: bom,
            );
          } else {
            await _controller.updateMenu(
              id: menu.id,
              name: name,
              description: description,
              price: price,
            );
            if (bom.isNotEmpty) {
              await _controller.setBOM(menu.id, bom);
            }
          }
          Get.back();
          _controller.fetchMenus();
        },
      ),
    );
  }

  void _confirmDelete(int id) {
    Get.defaultDialog(
      title: 'Confirm Delete',
      content: const Text('Are you sure you want to delete this menu?'),
      onConfirm: () async {
        await _controller.deleteMenu(id);
        _controller.fetchMenus();
        Get.back();
      },
      onCancel: () => Get.back(),
    );
  }
}