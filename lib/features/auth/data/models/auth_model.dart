import 'package:gestari_client/features/auth/data/models/user_model.dart';

class LoginResponse {
  String token;
  UserModel user;

  LoginResponse(this.token, this.user);

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      json['token'],
      UserModel.fromJson(json['user']),
    );
  }
}