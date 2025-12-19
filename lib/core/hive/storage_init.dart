import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';

class StorageInit {
  static const _secureStorage = FlutterSecureStorage();

  static Future<List<int>> _getHiveKey() async {
    final stored = await _secureStorage.read(key: 'hive_key');
    if (stored != null) {
      return base64Url.decode(stored);
    }

    final key = Hive.generateSecureKey();

    await _secureStorage.write(key: 'hive_key', value: base64UrlEncode(key));

    return key;
  }

  static Future<void> init() async {
    await Hive.initFlutter();

    final key = await _getHiveKey();

    await Hive.openBox('secure', encryptionCipher: HiveAesCipher(key));

    await Hive.openBox('settings');
  }
}
