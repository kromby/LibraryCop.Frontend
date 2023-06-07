import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:logger/logger.dart';

class JWTInteractor {
  final String jwtLocation = 'JWT';
  final Logger log = Logger();

  Future<bool> isValid() async {
    // const storage = FlutterSecureStorage();

    bool result = false;

    String? jwt = await get();

    log.d('Checking JWT');
    if (jwt.length < 20) return false;

    log.d('Decode JWT');
    Map<String, dynamic> decodedToken = JwtDecoder.decode(jwt);

    int expirationTimestamp = decodedToken['exp'];
    log.d('JWT expirationTimestamp: $expirationTimestamp');
    int currentTimestamp =
        DateTime.now().millisecondsSinceEpoch ~/ 1000; // Convert to seconds
    result = expirationTimestamp > currentTimestamp;
    log.d('JWT result: $result');

    return result;
  }

  void save(String jwt) {
    const storage = FlutterSecureStorage();

    storage.write(key: jwtLocation, value: jwt);
  }

  Future<String> get() async {
    const storage = FlutterSecureStorage();
    String? jwt = await storage.read(key: jwtLocation);

    if (jwt == null || jwt.isEmpty) {
      return '';
    }

    return jwt;
  }

  void delete() async {
    const storage = FlutterSecureStorage();
    await storage.delete(key: jwtLocation);
    log.d('JWT deleted');
  }
}
