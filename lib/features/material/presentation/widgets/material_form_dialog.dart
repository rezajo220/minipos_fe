import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/material/domain/entities/material.dart' as M;

class MaterialFormDialog extends StatelessWidget {
  final String? name, unit;
  final double? stock;
  final Future<void> Function({required String name, required double stock, required String unit, int? id}) onSave;

  MaterialFormDialog({
  super.key,
  this.material,
  required this.onSave,
}) : 
  name = material?.name,
  stock = material?.stock,
  unit = material?.unit;

final M.Material? material;

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController(text: name);
    final stockController = TextEditingController(text: stock?.toString());
    final unitController = TextEditingController(text: unit);

    return AlertDialog(
      title: Text(name == null ? 'Add Material' : 'Edit Material'),
      content: SizedBox(
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: stockController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Stock'),
            ),
            TextField(
              controller: unitController,
              decoration: const InputDecoration(labelText: 'Unit'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            final name = nameController.text.trim();
            final stockStr = stockController.text.trim();
            final unit = unitController.text.trim();

            if (name.isEmpty || unit.isEmpty || stockStr.isEmpty) {
              Get.snackbar('Error', 'All fields are required');
              return;
            }

            final stock = double.tryParse(stockStr);
            if (stock == null || stock < 0) {
              Get.snackbar('Error', 'Invalid stock value');
              return;
            }

            onSave(
              name: name,
              stock: stock,
              unit: unit,
              id: material?.id, 
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}