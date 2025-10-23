import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SharedPreferences sharedPreferences;

  AuthRepositoryImpl(this.remoteDataSource, this.sharedPreferences);

  @override
  Future<Either<Failure, User>> login(String username, String password) async {
    try {
      final userModel = await remoteDataSource.login(username, password);
      await saveToken(userModel.token);
      await saveUser(userModel.user);
      return Right(userModel.user);
    } on DioException catch (e) {
      final message = e.response?.data is Map
          ? e.response?.data['error'] ?? 'Login failed'
          : 'Login failed';
      return Left(ServerFailure(message));
    }
  }

  @override
  Future<Either<Failure, void>> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      await remoteDataSource.register(
        username: username,
        email: email,
        password: password,
      );
      return const Right(null);
    } on DioException catch (e) {
      final message = e.response?.data is Map
          ? e.response?.data['error'] ?? 'Registration failed'
          : 'Registration failed';
      return Left(ServerFailure(message));
    }
  }

  @override
  Future<void> saveToken(String token) async {
    await sharedPreferences.setString(AppConstants.tokenKey, token);
  }

  @override
  Future<void> saveUser(User user) async {
    await sharedPreferences.setString(
      AppConstants.userKey,
      jsonEncode({
        'id': user.id,
        'username': user.username,
        'role': user.role,
      }),
    );
  }

  @override
  Future<String?> getToken() async {
    return sharedPreferences.getString(AppConstants.tokenKey);
  }

  @override
  Future<User?> getUser() async {
    final userStr = sharedPreferences.getString(AppConstants.userKey);
    if (userStr == null) return null;
    final json = jsonDecode(userStr);
    return User(
      id: json['id'],
      username: json['username'],
      role: json['role'],
    );
  }

  @override
  Future<void> clearSession() async {
    await sharedPreferences.remove(AppConstants.tokenKey);
    await sharedPreferences.remove(AppConstants.userKey);
  }

  @override
  Future<void> logout() async {
    await clearSession(); // already implemented
  }
}