import 'package:book_shoppy/core/hive/boxes/access_token.dart';
import 'package:book_shoppy/features/auth/interfaces/auth_repository.dart';
import 'package:book_shoppy/features/auth/models/user/user.dart';
import 'package:book_shoppy/features/auth/services/auth_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;

  AuthRepositoryImpl(this._authService);

  @override
  Future<User> login(String username, String password) async {
    try {
      final response = await _authService.login(username, password);

      if (response['accessToken'] != null) {
        await AccessToken.save(response['accessToken']);
      }

      return User.fromJson(response['user']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  void logout() {
    AccessToken.delete();
  }

  @override
  bool isLoggedIn() {
    return AccessToken.exists();
  }
}
