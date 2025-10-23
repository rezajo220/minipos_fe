import 'package:dio/dio.dart';
import 'api_client.dart';

class AppApi {
  final ApiClient _client;

  AppApi(this._client);

  Future<Response> post(String path, dynamic data) =>
      _client.dio.post(path, data: data);

  Future<Response> get(String path) => _client.dio.get(path);

  Future<Response> put(String path, dynamic data) =>
      _client.dio.put(path, data: data);

  Future<Response> delete(String path) => _client.dio.delete(path);
}