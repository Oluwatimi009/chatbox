import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static final flutterSecureStorage = FlutterSecureStorage();
  static String themekey = "theme_mode";


    storeThemeMode(String value) async{
    flutterSecureStorage.write(key: themekey, value: value);

  }
  static Future <String?> getThemeMode() async {
    return await flutterSecureStorage.read(key: themekey);
  }

  static getStoreThemeMode() {}
}
 