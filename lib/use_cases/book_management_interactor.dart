import 'dart:convert';

import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:logger/logger.dart';
import 'package:http/http.dart' as http;

class BookManagementInteractor {
  final Environment env;
  final Logger log = Logger();

  BookManagementInteractor({required this.env});

  Future<String> saveBook(String isbn, String title, String author,
      String publisher, int publishYear) async {
    final String apiPath = env.apiPath;
    final String apiCode = env.apiCode;
    final Uri url = Uri.parse('$apiPath/books/$isbn?code=$apiCode');

    String jwt = await JWTInteractor().get();

    Map<String, String> headers = {
      // 'Accept': 'application/json',
      'Content-Type': 'application/json; charset=UTF-8',
      'X-Custom-Authorization': 'token $jwt'
    };

    final book = jsonEncode({
      'title': title,
      'author': author,
      'publisher': publisher,
      'publishYear': publishYear
    });

    final response = await http.post(url, headers: headers, body: book);

    var statusCode = response.statusCode;

    if (statusCode != 201 && statusCode != 200) {
      log.e('Unexpected status: $statusCode when creating book: $title');
      throw Exception('Gat ekki skráð bók, reynið aftur síðar.');
    }

    return response.body;
  }
}
