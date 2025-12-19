import 'package:book_shoppy/features/auth/models/user/user.dart';

abstract class AuthRepository {
  Future<User> login(String username, String password);
  void logout();
  bool isLoggedIn();
}
