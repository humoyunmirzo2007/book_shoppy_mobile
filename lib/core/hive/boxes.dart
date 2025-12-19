import 'package:hive_flutter/hive_flutter.dart';

class Boxes {
  static Box secure() => Hive.box('secure');
  static Box settings() => Hive.box('settings');
}
