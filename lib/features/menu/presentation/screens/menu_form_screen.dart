import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../admin/presentation/controllers/admin_menu_controller.dart';

class MenuFormScreen extends StatelessWidget {
  const MenuFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminMenuController(Get.find(), Get.find()));
    final nameController = TextEditingController();
    final descController = TextEditingController();
    final priceController = TextEditingController();
    final selectedMaterials = <int, double>{};

    return Scaffold(
      appBar: AppBar(title: const Text('Create Menu')),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: descController, decoration: const InputDecoration(labelText: 'Description')),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Price'),
              ),
              const SizedBox(height: 20),
              const Text('Bill of Materials', style: TextStyle(fontWeight: FontWeight.bold)),
              ...controller.materials.map((mat) {
                final qtyController = TextEditingController();
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(child: Text('${mat.name} (${mat.unit})')),
                        SizedBox(
                          width: 100,
                          child: TextField(
                            controller: qtyController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(hintText: 'Qty'),
                            onChanged: (v) {
                              if (v.isEmpty) {
                                selectedMaterials.remove(mat.id);
                              } else {
                                selectedMaterials[mat.id] = double.tryParse(v) ?? 0.0;
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final name = nameController.text;
                  final desc = descController.text;
                  final price = double.tryParse(priceController.text) ?? 0.0;
                  if (name.isEmpty || price <= 0) {
                    Get.snackbar('Error', 'Invalid input');
                    return;
                  }
                  final bom = selectedMaterials.entries
                      .where((e) => e.value > 0)
                      .map((e) => {'material_id': e.key, 'quantity': e.value})
                      .toList();
                  controller.createMenu(
                    name: name,
                    description: desc,
                    price: price,
                    bom: bom,
                  ).then((_) {
                    Get.snackbar('Success', 'Menu created!');
                    Get.back();
                  }).catchError((e) {
                    Get.snackbar('Error', e.toString());
                  });
                },
                child: const Text('Save Menu'),
              ),
            ],
          ),
        );
      }),
    );
  }
}