import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class JWTInteractor {
  final String JWTLocation = 'JWT';

  bool isValid() {
    const storage = FlutterSecureStorage();

    storage.read(key: JWTLocation).then((jwt) {
      if (jwt == null) return false;

      if (jwt.length < 20) return false;

      Map<String, dynamic> decodedToken = JwtDecoder.decode(jwt);

      int expirationTimestamp = decodedToken['exp'];
      int currentTimestamp =
          DateTime.now().millisecondsSinceEpoch ~/ 1000; // Convert to seconds
      return expirationTimestamp > currentTimestamp;
    }).onError((error, stackTrace) {
      return false;
    });

    return false;

    // if (jwt == null) return false;

    // if (jwt.length < 20) return false;

    // Map<String, dynamic> decodedToken = JwtDecoder.decode(jwt);

    // int expirationTimestamp = decodedToken['exp'];
    // int currentTimestamp =
    //     DateTime.now().millisecondsSinceEpoch ~/ 1000; // Convert to seconds
    // return expirationTimestamp > currentTimestamp;
  }
}
