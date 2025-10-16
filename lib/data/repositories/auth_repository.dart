import 'package:demo/core/constants/api_constants.dart';

import '../models/user_model.dart';
import '../services/api_service.dart';

class AuthRepository {
  Future<UserModel> login(String username, String password) async {
    try {
      final response = await ApiService.post(
        ApiConstants.login,
        {
          'username': username,
          'password': password,
          'expiresInMins': 60,
        },
      );

      return UserModel.fromJson(response);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
}
