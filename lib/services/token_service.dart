import 'package:bus_management/core/storage/secure_storage_service.dart';

class TokenService {
  static final SecureStorageService _secureStorage =
      SecureStorageService();

  static Future<void> saveToken(String token) async {
    await _secureStorage.saveToken(token);
  }

  static Future<String?> getToken() async {
    return await _secureStorage.getToken();
  }

  static Future<void> saveUserId(String userId) async {
    await _secureStorage.saveUserId(userId);
  }

  static Future<String?> getUserId() async {
    return await _secureStorage.getUserId();
  }

  static Future<void> clearToken() async {
    await _secureStorage.clearStorage();
  }
}


// import 'package:bus_management/core/storage/secure_storage_service.dart';

// class TokenService {
//   static final SecureStorageService _secureStorage =
//       SecureStorageService();

//   static Future<void> saveToken(String token) async {
//     await _secureStorage.saveToken(token);
//     print("TOKEN SAVED IN TOKEN SERVICE");
//   }

//   // static Future<String?> getToken() async {
//   //   final token = await _secureStorage.getToken();

//   //   print("TOKEN FROM SECURE STORAGE: ${token == null ? 'NULL' : 'TOKEN EXISTS'}");

//   //   return token;
//   // }

//   static Future<String?> getToken() async {
//   final token = await _secureStorage.getToken();

//   print(
//     "TOKEN CHECK: ${token == null || token.isEmpty ? 'NO TOKEN' : 'TOKEN EXISTS'}",
//   );

//   return token;
// }

//   static Future<void> saveUserId(String userId) async {
//     await _secureStorage.saveUserId(userId);
//   }

//   static Future<String?> getUserId() async {
//     return await _secureStorage.getUserId();
//   }

//   static Future<void> clearToken() async {
//     await _secureStorage.clearStorage();
//   }
// }