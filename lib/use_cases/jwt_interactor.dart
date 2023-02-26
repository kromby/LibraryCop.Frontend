import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class JWTInteractor {
  final String JWTLocation = 'JWT';

  Future<bool> isValid() async {
    const storage = FlutterSecureStorage();

    print('Smuuu');

    bool result = false;

    String? jwt = await storage.read(key: JWTLocation);

    print('Checking JWT');
    if (jwt == null) return false;

    if (jwt.length < 20) return false;

    print('Decode JWT');
    Map<String, dynamic> decodedToken = JwtDecoder.decode(jwt);

    int expirationTimestamp = decodedToken['exp'];
    print('JWT expirationTimestamp: $expirationTimestamp');
    int currentTimestamp =
        DateTime.now().millisecondsSinceEpoch ~/ 1000; // Convert to seconds
    result = expirationTimestamp > currentTimestamp;
    print('JWT result: $result');

    return result;
  }

  void save(String jwt) {
    const storage = FlutterSecureStorage();

    storage.write(key: JWTLocation, value: jwt);
  }

  void delete() async {
    const storage = FlutterSecureStorage();
    await storage.delete(key: JWTLocation);
    print('JWT deleted');
  }
}
