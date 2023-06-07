import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class AuthenticationInteractor {
  final String apiPath;
  final String apiCode;
  final Logger log = Logger();

  AuthenticationInteractor({required this.apiPath, required this.apiCode});

  Future<String> authenticate(String username, String password) async {
    final url = Uri.parse('$apiPath/authenticate?code=$apiCode');

    Map<String, String> headers = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
    };

    Map<String, dynamic> data = {
      'username': username,
      'password': password,
    };

    String jsonData = jsonEncode(data);

    final response = await http.post(url, headers: headers, body: jsonData);
    var statusCode = response.statusCode;

    if (statusCode == 200) {
      return response.body.replaceAll('"', '');
    } else if (statusCode == 401) {
      //return 'Notendanafn og/eða lykilorð ekki rétt';
      throw Exception('Notendanafn og/eða lykilorð ekki rétt');
    } else {
      log.e(
          'Unexpected status code in authentication username: $username, status: $statusCode');
      throw Exception('Upp kom villa í innskráningu');
    }
  }
}
