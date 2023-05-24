import 'dart:convert';

import 'package:http/http.dart' as http;

class AuthenticationInteractor {
  final String apiPath;
  final String apiCode;

  const AuthenticationInteractor(
      {required this.apiPath, required this.apiCode});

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
    } else if (statusCode == 404) {
      return 'Notendanafn og/eða lykilorð ekki rétt';
    } else {
      print(
          '[AuthenticationInteractor.authenticate(..)] username: $username, status: $statusCode');
      throw Exception('Upp kom villa í innskráningu');
    }
  }
}
