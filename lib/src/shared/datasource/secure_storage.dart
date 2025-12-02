import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  SecureStorage(this._secureStorage);

  final FlutterSecureStorage _secureStorage;

  Future<bool> get isAuthenticated async {
    final accessToken = await getAccessToken();
    final refreshToken = await getRefreshToken();

    final accessTokenValid = accessToken != null && accessToken.isNotEmpty;
    final refreshTokenValid = refreshToken != null && refreshToken.isNotEmpty;

    return accessTokenValid && refreshTokenValid;
  }

  Future<void> writeTokens(String accessToken, String refreshToken) async {
    await _secureStorage.write(key: 'accessToken', value: accessToken);
    await _secureStorage.write(key: 'refreshToken', value: refreshToken);
  }

  Future<void> deleteTokens() async {
    await _secureStorage.delete(key: 'accessToken');
    await _secureStorage.delete(key: 'refreshToken');
  }

  Future<String?> getAccessToken() async {
    return await _secureStorage.read(key: 'accessToken');
  }

  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: 'accessToken');
  }
}
