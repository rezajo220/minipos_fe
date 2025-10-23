import 'package:get/get.dart';
import '../../../material/data/datasource/material_remote_data_source.dart';

class AdminMaterialController extends GetxController {
  final MaterialRemoteDataSource dataSource;

  AdminMaterialController(this.dataSource);

  Future<void> createMaterial({
    required String name,
    required double stock,
    required String unit,
  }) async {
    await dataSource.createMaterial(
      name: name,
      stock: stock,
      unit: unit,
    );
  }
}