import 'package:book_shoppy/core/api/dio.dart';
import 'package:book_shoppy/features/auth/models/user/user.dart';

class AuthService {
  final HTTPService _httpService;

  AuthService(this._httpService);

  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await _httpService.post('/auth/login', {
        'username': username,
        'password': password,
      });

      final user = response['data']['user'];
      final userModel = User.fromJson(user);
      final accessToken = response['data']['token'];

      return {'user': userModel, 'accessToken': accessToken};
    } catch (e) {
      rethrow;
    }
  }
}
