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

  Future<void> writeTokens(
    String accessToken,
    String refreshToken, {
    int? id,
    String? profilePicUrl,
    String? name,
    String? nickname,
  }) async {
    await _secureStorage.write(key: 'accessToken', value: accessToken);
    await _secureStorage.write(key: 'refreshToken', value: refreshToken);

    if (id != null) {
      await _secureStorage.write(key: 'userId', value: id.toString());
    }
    if (profilePicUrl != null) {
      await _secureStorage.write(key: 'profilePicUrl', value: profilePicUrl);
    } else {
      await _secureStorage.delete(key: 'profilePicUrl');
    }
    if (name != null) {
      await _secureStorage.write(key: 'userName', value: name);
    }
    if (nickname != null) {
      await _secureStorage.write(key: 'userNickname', value: nickname);
    }
  }

  Future<void> deleteTokens() async {
    await _secureStorage.delete(key: 'accessToken');
    await _secureStorage.delete(key: 'refreshToken');
    await _secureStorage.delete(key: 'userId');
    await _secureStorage.delete(key: 'profilePicUrl');
    await _secureStorage.delete(key: 'userName');
    await _secureStorage.delete(key: 'userNickname');
  }

  Future<String?> getAccessToken() async {
    return await _secureStorage.read(key: 'accessToken');
  }

  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: 'refreshToken');
  }

  Future<int?> getUserId() async {
    final userIdString = await _secureStorage.read(key: 'userId');
    if (userIdString == null) return null;
    return int.tryParse(userIdString);
  }

  Future<String?> getProfilePicUrl() async {
    return await _secureStorage.read(key: 'profilePicUrl');
  }

  Future<String?> getName() async {
    return await _secureStorage.read(key: 'userName');
  }

  Future<String?> getNickname() async {
    return await _secureStorage.read(key: 'userNickname');
  }
}
