import 'package:dio/dio.dart';
import '../../../../core/network/app_api.dart';
import '../../domain/entities/material.dart';

class MaterialRemoteDataSource {
  final AppApi _api;

  MaterialRemoteDataSource(this._api);

  Future<List<Material>> getMaterials() async {
    final response = await _api.get('/api/materials');
    final List<dynamic> jsonList = response.data;
    return jsonList.map((e) => Material.fromJson(e)).toList();
  }

  Future<void> createMaterial({
    required String name,
    required double stock,
    required String unit,
  }) async {
    await _api.post('/api/materials', {
      'name': name,
      'stock': stock,
      'unit': unit,
    });
  }

  Future<void> updateMaterial(int id, Map<String, dynamic> data) async {
    await _api.put('/api/materials/$id', data);
  }

  Future<void> deleteMaterial(int id) async {
    await _api.delete('/api/materials/$id');
  }
}