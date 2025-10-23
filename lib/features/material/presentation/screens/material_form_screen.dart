import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../admin/presentation/controllers/admin_material_controller.dart';

class MaterialFormScreen extends StatelessWidget {
  const MaterialFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminMaterialController(Get.find()));
    final nameController = TextEditingController();
    final stockController = TextEditingController();
    final unitController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Create Material')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: stockController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Stock')),
            TextField(controller: unitController, decoration: const InputDecoration(labelText: 'Unit (e.g., kg, pcs)')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text;
                final stock = double.tryParse(stockController.text) ?? 0.0;
                final unit = unitController.text;

                if (name.isEmpty || unit.isEmpty || stock < 0) {
                  Get.snackbar('Error', 'Invalid input');
                  return;
                }

                controller.createMaterial(
                  name: name,
                  stock: stock,
                  unit: unit,
                ).then((_) {
                  Get.snackbar('Success', 'Material created!');
                  Get.back();
                }).catchError((e) {
                  Get.snackbar('Error', e.toString());
                });
              },
              child: const Text('Save Material'),
            ),
          ],
        ),
      ),
    );
  }
}