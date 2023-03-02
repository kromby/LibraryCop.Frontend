import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static Environment? _instance;

  factory Environment() {
    _instance ??= Environment._();
    return _instance!;
  }

  Environment._() {
    dotenv.load(fileName: "PROD.env").then((value) {
      apiPath = dotenv.env["API_PATH"]!;
      apiCode = dotenv.env["API_CODE"]!;
      var qrScannerText = dotenv.env["QR_SCANNER"]!;
      qrScannerSupported = bool.fromEnvironment(qrScannerText);
    });
  }

  late final String apiPath;
  late final String apiCode;
  late final bool qrScannerSupported;

  // Environment() {
  //   dotenv.load(fileName: "PROD.env").then((value) {
  //     apiPath = dotenv.env["API_PATH"]!;
  //     apiCode = dotenv.env["API_CODE"]!;
  //     var qrScannerText = dotenv.env["QR_SCANNER"]!;
  //     qrScannerSupported = bool.fromEnvironment(qrScannerText);
  //   });
  // }
}
