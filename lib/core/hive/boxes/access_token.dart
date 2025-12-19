import 'package:book_shoppy/core/hive/boxes.dart';
import 'package:book_shoppy/core/hive/constants.dart';

class AccessToken {
  static Future<void> save(String token) async {
    Boxes.secure().put(HiveKeys.accessToken, token);
  }

  static String? get() {
    final token = Boxes.secure().get(HiveKeys.accessToken);
    return token;
  }

  static Future<void> delete() async {
    await Boxes.secure().delete(HiveKeys.accessToken);
  }

  static bool exists() {
    return Boxes.secure().containsKey(HiveKeys.accessToken);
  }
}
