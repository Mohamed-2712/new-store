import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CacheHelper {
  static final storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true)
  );
  
  static Future<String?> getToken() async{
    return await storage.read(key: "token");
  }
  static Future<String?> saveToken(String token) async{
    return await storage.read(key: "token",);
  }
  static Future<String?> deleteToken() async{
    return await storage.read(key: "token");
  }
}