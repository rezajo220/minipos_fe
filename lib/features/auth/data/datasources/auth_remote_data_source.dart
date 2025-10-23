import 'package:dio/dio.dart';
import '../../../../core/network/app_api.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final AppApi _api;

  AuthRemoteDataSource(this._api);

  Future<UserModel> login(String username, String password) async {
    print("🔹 Sending login request...");
    print("Username: $username");
    print("Password: $password");

    final response = await _api.post('/login', {
      'username': username,
      'password': password,
    });

    print("🔹 Response status: ${response.statusCode}");
    print("🔹 Response data: ${response.data}");

    return UserModel.fromJson(response.data);
  }


  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    await _api.post('/register', {
      'username': username,
      'email': email,
      'password': password,
    });
  }
}