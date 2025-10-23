import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/material/domain/entities/material.dart' as M;
import 'package:mini_pos_flutter/features/material/presentation/controllers/material_controller.dart';
import 'package:mini_pos_flutter/features/material/presentation/widgets/material_form_dialog.dart';

class MaterialTableScreen extends StatefulWidget {
  const MaterialTableScreen({super.key});

  @override
  State<MaterialTableScreen> createState() => _MaterialTableScreenState();
}

class _MaterialTableScreenState extends State<MaterialTableScreen> {
  late final MaterialController _controller;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller = Get.find<MaterialController>();
    _controller.fetchMaterials();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _refreshMaterials() async {
    await _controller.fetchMaterials();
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
        title: const Text('Materials'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showMaterialForm(),
          ),
        ],
      ),
      body: Obx(() {
        if (_controller.isLoading && _controller.materials.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: _refreshMaterials,
          child: _controller.materials.isEmpty
              ? const Center(child: Text('No materials found'))
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('ID')),
                      DataColumn(label: Text('Name')),
                      DataColumn(label: Text('Stock')),
                      DataColumn(label: Text('Unit')),
                      DataColumn(label: Text('Actions')),
                    ],
                    rows: _controller.materials.map((material) {
                      return DataRow(
                        cells: [
                          DataCell(Text(material.id.toString())),
                          DataCell(Text(material.name)),
                          DataCell(Text(material.stock.toString())),
                          DataCell(Text(material.unit)),
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () => _showMaterialForm(material: material),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => _confirmDelete(material.id),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
        );
      }),
    );
  }

  void _showMaterialForm({M.Material? material}) { 
    Get.dialog(
  MaterialFormDialog(
    material: material,
    onSave: ({required String name, required double stock, required String unit, int? id}) async {
      if (id == null) {
        await _controller.createMaterial(name: name, stock: stock, unit: unit);
      } else {
        await _controller.updateMaterial(id: id, name: name, stock: stock, unit: unit);
      }
      Get.back();
      _controller.fetchMaterials();
    },
  ),
);
  }

  void _confirmDelete(int id) {
    Get.defaultDialog(
      title: 'Confirm Delete',
      content: const Text('Are you sure you want to delete this material?'),
      onConfirm: () async {
        await _controller.deleteMaterial(id);
        _controller.fetchMaterials();
        Get.back();
      },
      onCancel: () => Get.back(),
    );
  }
}