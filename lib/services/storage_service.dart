import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StorageService {

  FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async{
    await storage.write(key: 'auth_token', value: token);
  }

  Future<String?> getToken() async{
    String? token = await storage.read(key: 'auth_token');

    return token;
  }

  Future<void> clearToken() async{
    await storage.delete(key: 'auth_token');
  }
}