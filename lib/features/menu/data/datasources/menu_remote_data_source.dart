import 'package:dio/dio.dart';
import 'package:mini_pos_flutter/features/menu/domain/entities/menu.dart';
import '../../../../core/network/app_api.dart';

class MenuRemoteDataSource {
  final AppApi _api;

  MenuRemoteDataSource(this._api);

  Future<List<Menu>> getMenus() async {
    final response = await _api.get('/api/menus');
    final List<dynamic> jsonList = response.data['data'] ?? [];
    return jsonList.map((e) => Menu.fromJson(e)).toList();
  }

  Future<Map<String, dynamic>> createMenu(Map<String, dynamic> data) async {
    final response = await _api.post('/api/menus', data);
    return response.data;
  }

  Future<void> updateMenu(int id, Map<String, dynamic> data) async {
    await _api.put('/api/menus/$id', data);
  }

  Future<void> setBOM(int menuId, List<Map<String, dynamic>> bom) async {
    await _api.put('/api/menus/$menuId/bom', {'bom': bom});
  }

  Future<void> deleteMenu(int id) async {
    await _api.delete('/api/menus/$id');
  }
}