import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/material/presentation/controllers/material_controller.dart';
import 'package:mini_pos_flutter/features/menu/domain/entities/menu.dart';

class MenuFormDialog extends StatefulWidget {
  final Menu? menu;
  final Future<void> Function({
    required String name,
    required String description,
    required double price,
    required List<Map<String, dynamic>> bom,
  }) onSave;

  const MenuFormDialog({
    super.key,
    this.menu,
    required this.onSave,
  });

  @override
  State<MenuFormDialog> createState() => _MenuFormDialogState();
}

class _MenuFormDialogState extends State<MenuFormDialog> {
  late final MaterialController _materialController;
  final nameController = TextEditingController();
  final descController = TextEditingController();
  final priceController = TextEditingController();
  final Map<int, double> _selectedMaterials = {};

  @override
  void initState() {
    super.initState();
    _materialController = Get.find<MaterialController>();
    _materialController.fetchMaterials();

    if (widget.menu != null) {
      nameController.text = widget.menu!.name;
      descController.text = widget.menu!.description;
      priceController.text = widget.menu!.price.toString();
      for (var bom in widget.menu!.bom) {
        _selectedMaterials[bom.material.id] = bom.quantity;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.menu == null ? 'Add Menu' : 'Edit Menu'),
      content: SizedBox(
        width: 400,
        child: Obx(() {
          return SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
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
                const SizedBox(height: 16),
                const Text('Bill of Materials', style: TextStyle(fontWeight: FontWeight.bold)),
                ..._materialController.materials.map((material) {
                  final qtyController = TextEditingController(
                    text: _selectedMaterials[material.id]?.toString() ?? '',
                  );
                  return ListTile(
                    title: Text('${material.name} (${material.unit})'),
                    trailing: SizedBox(
                      width: 80,
                      child: TextField(
                        controller: qtyController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(hintText: 'Qty'),
                        onChanged: (value) {
                          if (value.isEmpty) {
                            _selectedMaterials.remove(material.id);
                          } else {
                            _selectedMaterials[material.id] = double.tryParse(value) ?? 0.0;
                          }
                        },
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        }),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            final name = nameController.text.trim();
            final desc = descController.text.trim();
            final priceStr = priceController.text.trim();

            if (name.isEmpty || priceStr.isEmpty) {
              Get.snackbar('Error', 'Name and price are required');
              return;
            }

            final price = double.tryParse(priceStr);
            if (price == null || price <= 0) {
              Get.snackbar('Error', 'Invalid price');
              return;
            }

            final bom = _selectedMaterials.entries
                .where((e) => e.value > 0)
                .map((e) => {
                      'material_id': e.key,
                      'quantity': e.value,
                    })
                .toList();

            widget.onSave(
              name: name,
              description: desc,
              price: price,
              bom: bom,
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}