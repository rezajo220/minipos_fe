import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_menu_controller.dart';

class MenuFormScreen extends StatelessWidget {
  const MenuFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminMenuController(
      Get.find(),
      Get.find(),
    ));

    final nameController = TextEditingController();
    final descController = TextEditingController();
    final priceController = TextEditingController();

    // Track selected materials and quantities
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
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Price'),
              ),
              const SizedBox(height: 20),
              const Text('Select Materials for BOM', style: TextStyle(fontWeight: FontWeight.bold)),
              ...controller.materials.map((material) {
                final quantityController = TextEditingController();
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text('${material.name} (${material.unit})'),
                        ),
                        SizedBox(
                          width: 100,
                          child: TextField(
                            controller: quantityController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: 'Qty',
                              contentPadding: EdgeInsets.symmetric(horizontal: 8),
                            ),
                            onChanged: (value) {
                              if (value.isEmpty) {
                                selectedMaterials.remove(material.id);
                              } else {
                                selectedMaterials[material.id] = double.tryParse(value) ?? 0.0;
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
                    Get.snackbar('Error', 'Please fill all fields');
                    return;
                  }

                  final bom = selectedMaterials.entries
                      .where((e) => e.value > 0)
                      .map((e) => {
                            'material_id': e.key,
                            'quantity': e.value,
                          })
                      .toList();

                  controller.createMenu(
                    name: name,
                    description: desc,
                    price: price,
                    bom: bom,
                  ).then((menuId) {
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