import 'package:dartz/dartz.dart';
import '../entities/user.dart';
import '../../../../core/error/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(String username, String password);
  Future<Either<Failure, void>> register({
    required String username,
    required String email,
    required String password,
  });
  Future<void> saveToken(String token);
  Future<void> saveUser(User user);
  Future<String?> getToken();
  Future<User?> getUser();
  Future<void> clearSession();
  Future<void> logout();
}