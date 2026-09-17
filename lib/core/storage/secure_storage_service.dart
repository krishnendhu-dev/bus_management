import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final FlutterSecureStorage storage = FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await storage.write(
      key: 'token',
      value: token,
    );
  }

  Future<String?> getToken() async {
    return await storage.read(
      key: 'token',
    );
  }

  Future<void> saveUserId(String userId) async {
    await storage.write(
      key: 'userId',
      value: userId,
    );
  }

  Future<String?> getUserId() async {
    return await storage.read(
      key: 'userId',
    );
  }

  Future<void> clearStorage() async {
    await storage.deleteAll();
  }
}