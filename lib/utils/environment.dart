import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';

class Environment {
  static Environment? _instance;
  final Logger log = Logger();

  factory Environment() {
    _instance ??= Environment._();
    return _instance!;
  }

  Environment._() {
    log.d('Reading env variables');
    dotenv.load(fileName: "PROD.env").then((value) {
      apiPath = dotenv.env["API_PATH"]!;
      apiCode = dotenv.env["API_CODE"]!;
      log.d('apiPath: $apiPath');
      var qrScannerText = dotenv.env["QR_SCANNER"]!;
      qrScannerSupported = qrScannerText.toLowerCase() == 'true';
      log.d('qrScannerSupported: $qrScannerSupported');

      firebaseApiKeyWeb = dotenv.env["FIREBASE_API_KEY_WEB"]!;
      firebaseApiKeyAndroid = dotenv.env["FIREBASE_API_KEY_ANDROID"]!;
      firebaseApiKeyIos = dotenv.env["FIREBASE_API_KEY_IOS"]!;
      firebaseAppID = dotenv.env["FIREBASE_APP_ID"]!;
      firebaseMessagingSenderID = dotenv.env["FIREBASE_MSG_SENDER_ID"]!;
      firebaseProjectID = dotenv.env["FIREBASE_PROJECT_ID"]!;
      firebaseMeasurementID = dotenv.env["FIREBASE_MEASUREMENT_ID"]!;
    });
  }

  late final String apiPath;
  late final String apiCode;
  late final bool qrScannerSupported;

  late final String firebaseApiKeyWeb;
  late final String firebaseApiKeyAndroid;
  late final String firebaseApiKeyIos;
  late final String firebaseAppID;
  late final String firebaseProjectID;
  late final String firebaseMessagingSenderID;
  late final String firebaseMeasurementID;

  // Environment() {
  //   dotenv.load(fileName: "PROD.env").then((value) {
  //     apiPath = dotenv.env["API_PATH"]!;
  //     apiCode = dotenv.env["API_CODE"]!;
  //     var qrScannerText = dotenv.env["QR_SCANNER"]!;
  //     qrScannerSupported = bool.fromEnvironment(qrScannerText);
  //   });
  // }
}
