import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';

class UserModel extends Equatable {
  final String token;
  final User user;

  const UserModel({required this.token, required this.user});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      token: json['token'],
      user: User(
        id: json['user']['id'],
        username: json['user']['username'],
        role: json['user']['role'],
      ),
    );
  }

  @override
  List<Object?> get props => [token, user];
}