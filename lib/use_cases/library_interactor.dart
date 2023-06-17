import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:logger/logger.dart';

class LibraryInteractor {
  final Environment env;
  final Logger log = Logger();
  late String apiPath;
  late String apiCode;
  late Map<String, String> defaultHeaders;

  LibraryInteractor(this.env) {
    apiPath = env.apiPath;
    apiCode = env.apiCode;
  }

  Future<void> _initializeDefaultHeaders() async {
    String jwt = await JWTInteractor().get();
    defaultHeaders = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
      'X-Custom-Authorization': 'token $jwt'
    };
  }

  Future addBook(String isbn, String method, String path) async {
    await executeSimpleRequest(path, method, isbn);
  }

  Future borrowBook(String isbn, String method, String path) async {
    await executeSimpleRequest(path, method, isbn);
  }

  Future<void> executeSimpleRequest(
      String path, String method, String isbn) async {
    await _initializeDefaultHeaders();
    final url = Uri.parse('$apiPath$path?code=$apiCode');

    Response response;
    if (method.toLowerCase() == 'post') {
      response = await http.post(url, headers: defaultHeaders);
    } else if (method.toLowerCase() == 'put') {
      response = await http.put(url, headers: defaultHeaders);
    } else {
      throw Exception('Method \'$method\' not supported');
    }
    var statusCode = response.statusCode;

    if (statusCode != 201 && statusCode != 200) {
      log.e('Unexpected status: $statusCode when adding book: $isbn');
      throw Exception('Það kom upp óvænt villa.');
    }
  }
}
