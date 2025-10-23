import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mini_pos_flutter/features/menu/domain/entities/menu.dart';
import 'package:mini_pos_flutter/features/menu/domain/repositories/menu_repository.dart';
import '../../data/repositories/menu_repository_impl.dart';

class MenuController extends GetxController {
  final MenuRepository repository;
  final _menus = <Menu>[].obs;
  final _isLoading = false.obs;

  MenuController(this.repository);

  List<Menu> get menus => _menus;
  bool get isLoading => _isLoading.value;

  Future<void> fetchMenus() async {
    _isLoading.value = true;
    final result = await repository.getAll(Get.context!);
    _isLoading.value = false;
    result.fold((_) {}, (menus) => _menus.assignAll(menus));
  }

  Future<void> createMenu({
    required String name,
    required String description,
    required double price,
    required List<Map<String, dynamic>> bom,
  }) async {
    final result = await repository.create(Get.context!, name, description, price, bom);
    result.fold((_) {}, (_) => fetchMenus());
  }

  Future<void> updateMenu({
    required int id,
    required String name,
    required String description,
    required double price,
  }) async {
    final result = await repository.update(Get.context!, id, name, description, price);
    result.fold((_) {}, (_) => fetchMenus());
  }

  Future<void> setBOM(int menuId, List<Map<String, dynamic>> bom) async {
    await repository.setBOM(Get.context!, menuId, bom);
  }

  Future<void> deleteMenu(int id) async {
    final result = await repository.delete(Get.context!, id);
    result.fold((_) {}, (_) => fetchMenus());
  }
}