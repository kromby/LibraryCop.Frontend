import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class JWTInteractor {
  final String JWTLocation = 'JWT';

  Future<bool> isValid() async {
    const storage = FlutterSecureStorage();

    bool result = false;

    String? jwt = await get();

    print('[JWTInteractor.isValid()] Checking JWT');
    if (jwt.length < 20) return false;

    print('[JWTInteractor.isValid()] Decode JWT');
    Map<String, dynamic> decodedToken = JwtDecoder.decode(jwt);

    int expirationTimestamp = decodedToken['exp'];
    print(
        '[JWTInteractor.isValid()] JWT expirationTimestamp: $expirationTimestamp');
    int currentTimestamp =
        DateTime.now().millisecondsSinceEpoch ~/ 1000; // Convert to seconds
    result = expirationTimestamp > currentTimestamp;
    print('[JWTInteractor.isValid()] JWT result: $result');

    return result;
  }

  void save(String jwt) {
    const storage = FlutterSecureStorage();

    storage.write(key: JWTLocation, value: jwt);
  }

  Future<String> get() async {
    const storage = FlutterSecureStorage();
    String? jwt = await storage.read(key: JWTLocation);

    if (jwt == null || jwt.isEmpty) {
      return '';
    }

    return jwt;
  }

  void delete() async {
    const storage = FlutterSecureStorage();
    await storage.delete(key: JWTLocation);
    print('[JWTInteractor.delete()] JWT deleted');
  }
}
