import 'package:get/get.dart';
import '../../../menu/data/datasources/menu_remote_data_source.dart';
import '.././../../material/data/datasource/material_remote_data_source.dart';
import '../../../material/domain/entities/material.dart';

class AdminMenuController extends GetxController {
  final MenuRemoteDataSource menuDataSource;
  final MaterialRemoteDataSource materialDataSource;

  AdminMenuController(this.menuDataSource, this.materialDataSource);

  final _materials = <Material>[].obs;
  final _isLoading = false.obs;

  List<Material> get materials => _materials;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    fetchMaterials();
    super.onInit();
  }

  Future<void> fetchMaterials() async {
    _isLoading.value = true;
    try {
      final list = await materialDataSource.getMaterials();
      _materials.assignAll(list);
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> createMenu({
    required String name,
    required String description,
    required double price,
    required List<Map<String, dynamic>> bom,
  }) async {
    final menuResponse = await menuDataSource.createMenu({
      'name': name,
      'description': description,
      'price': price,
    });
    final menuId = menuResponse['id'] as int;
    await menuDataSource.setBOM(menuId, bom);
  }
}