import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'constants.dart';

class Themes {
  static final light = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.indigo,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(elevation: 0),
  );

  static final dark = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.indigo,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: AppBarTheme(elevation: 0),
  );
}

class ThemeService {
  final _box = GetStorage(Constants.storageBox);

  ThemeMode get theme {
    bool isDark = _box.read(Constants.themeKey) ?? false;
    return isDark ? ThemeMode.dark : ThemeMode.light;
  }

  void switchTheme() {
    bool isDark = _box.read(Constants.themeKey) ?? false;
    _box.write(Constants.themeKey, !isDark);
    Get.changeThemeMode(!isDark ? ThemeMode.dark : ThemeMode.light);
  }
}
