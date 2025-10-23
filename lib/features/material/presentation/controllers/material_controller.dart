import 'package:flutter/material.dart' hide Material;
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/material/domain/repositories/material_repository.dart';
import '../../domain/entities/material.dart';
import '../../data/repositories/material_repository_impl.dart';

class MaterialController extends GetxController {
  final MaterialRepository repository;
  final _materials = <Material>[].obs;
  final _isLoading = false.obs;

  MaterialController(this.repository);

  List<Material> get materials => _materials;
  bool get isLoading => _isLoading.value;

  Future<void> fetchMaterials() async {
    _isLoading.value = true;
    final result = await repository.getAll(Get.context!);
    _isLoading.value = false;
    result.fold((_) {}, (materials) => _materials.assignAll(materials));
  }

  Future<void> createMaterial({required String name, required double stock, required String unit}) async {
    final result = await repository.create(Get.context!, Material(id: 0, name: name, stock: stock, unit: unit));
    result.fold((_) {}, (_) => fetchMaterials());
  }

  Future<void> updateMaterial({required int id, required String name, required double stock, required String unit}) async {
    final result = await repository.update(Get.context!, Material(id: id, name: name, stock: stock, unit: unit));
    result.fold((_) {}, (_) => fetchMaterials());
  }

  Future<void> deleteMaterial(int id) async {
    final result = await repository.delete(Get.context!, id);
    result.fold((_) {}, (_) => fetchMaterials());
  }
}