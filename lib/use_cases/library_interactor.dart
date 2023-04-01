import 'package:http/http.dart' as http;
import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';

class LibraryInteractor {
  final Environment env;

  LibraryInteractor(this.env);

  Future addBook(String isbn, String path) async {
    final String apiPath = env.apiPath;
    final String apiCode = env.apiCode;
    final url = Uri.parse('$apiPath$path?code=$apiCode');

    String jwt = await JWTInteractor().get();

    Map<String, String> headers = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
      'X-Custom-Authorization': 'token $jwt'
    };

    final response = await http.post(url, headers: headers);
    var statusCode = response.statusCode;

    if (statusCode == 201) {
      // Read body
      var temp = response.body;
    } else {
      print('[LibraryInteractor.addBook(..)] isbn: $isbn, status: $statusCode');
      throw Exception('Upp kom villa í innskráningu');
    }
  }
}
