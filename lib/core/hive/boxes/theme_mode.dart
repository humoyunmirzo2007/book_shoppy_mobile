// core/storage/theme_storage.dart
import 'package:book_shoppy/core/enums/app_theme_mode.dart';
import 'package:book_shoppy/core/hive/boxes.dart';
import 'package:book_shoppy/core/hive/constants.dart';

class ThemeStorage {
  static Future<void> save(AppThemeMode mode) async {
    Boxes.settings().put(HiveKeys.themeMode, mode.name);
  }

  static AppThemeMode get() {
    final value = Boxes.settings().get(HiveKeys.themeMode);

    return AppThemeMode.values.firstWhere(
      (e) => e.name == value,
      orElse: () => AppThemeMode.light,
    );
  }
}
