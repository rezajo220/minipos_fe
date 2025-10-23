import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:mini_pos_flutter/core/utils/jwt_helper.dart';
import 'package:mini_pos_flutter/features/auth/presentation/screens/login_screen.dart';
import 'package:mini_pos_flutter/features/main/presentation/screens/main_screen.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository repository;
  final _isLoading = false.obs;
  final _error = ''.obs;
  User? _currentUser;

  AuthController(this.repository);

  bool get isLoading => _isLoading.value;
  String get error => _error.value;
  User? get currentUser => _currentUser;

  void setLoading(bool value) => _isLoading.value = value;
  void setError(String value) => _error.value = value;

  Future<bool> login(String username, String password) async {
    setLoading(true);
    setError('');
    final result = await repository.login(username, password);
    setLoading(false);

    result.fold(
      (failure) {
        setError(failure.message);
        return false;
      },
      (user) {
        _currentUser = user;
        Get.offAllNamed('/main');
        return true;
      },
    );
    return false;
  }

  Future<bool> register({
    required String username,
    required String email,
    required String password,
  }) async {
    setLoading(true);
    setError('');
    final result = await repository.register(
      username: username,
      email: email,
      password: password,
    );
    setLoading(false);

    result.fold(
      (failure) {
        setError(failure.message);
        return false;
      },
      (success) {
        Get.offAllNamed('/login');
        return true;
      },
    );
    return false;
  }

Future<void> checkAuthStatus() async {
  try {
    final token = await repository.getToken();
    final user = await repository.getUser();

    if (token == null || user == null || isTokenExpired(token)) {
      Get.offAll(() =>  LoginScreen()); // ✅ CORRECT
    } else {
      _currentUser = user;
      Get.offAll(() => const MainScreen()); // ✅ CORRECT
    }
  } catch (e) {
    Get.offAll(() =>  LoginScreen()); // ✅ CORRECT
  }
}

Future<void> logout() async {
  await repository.logout();
  _currentUser = null;
  Get.offAll(() =>  LoginScreen()); // ✅ CORRECT
}

  bool isTokenExpired(String token) {
    try {
      final payload = Jwt.parseJwt(token);
      final exp = DateTime.fromMillisecondsSinceEpoch(payload['exp'] * 1000);
      return DateTime.now().isAfter(exp);
    } catch (e) {
      return true;
    }
  }
}