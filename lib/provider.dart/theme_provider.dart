import 'package:chatboxapp/core/database/secure_storage.dart';
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode? _themeMode;
  ThemeMode? get themeMode => _themeMode;
  ThemeProvider() {
    initialFun();
  }
  initialFun() async {
    var themeStatus = await SecureStorage.getStoreThemeMode();
    if (themeStatus == "true") {
      _themeMode = ThemeMode.dark;
      notifyListeners();
    } else if (themeStatus == "false") {
      _themeMode = ThemeMode.light;
      notifyListeners();
    } else if (themeStatus == null) {
      _themeMode = ThemeMode.system;
      notifyListeners();
    }
  }

  changeMode(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    print(isDark.toString());
    SecureStorage().storeThemeMode(isDark.toString());
  }
}
