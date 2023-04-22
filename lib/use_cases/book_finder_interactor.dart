import 'dart:convert';

import 'package:librarycop_frontent/utils/environment.dart';

import 'package:http/http.dart' as http;

import '../entities/book.dart';
import 'jwt_interactor.dart';

class BookFinderInteractor {
  final Environment env;

  BookFinderInteractor({required this.env});

  Future<List<Book>> findBooks(String title) async {
    final String apiPath = env.apiPath;
    final String apiCode = env.apiCode;
    final Uri url = Uri.parse('$apiPath/books?title=$title&code=$apiCode');

    String jwt = await JWTInteractor().get();

    Map<String, String> headers = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
      'X-Custom-Authorization': 'token $jwt'
    };

    final response = await http.get(url, headers: headers);

    if (response.statusCode == 200) {
      var jsonList = jsonDecode(response.body) as List;
      List<Book> books = jsonList.map((e) => (Book.fromJson(e))).toList();
      return books;
    } else {
      print('[BookFinderInteractor.findBooks] title: "$title"');
      var code = response.statusCode;
      print('[BookFinderInteractor.findBooks] statusCode: "$code"');
      print('[BookFinderInteractor.findBooks] JWT: "$jwt"');
      throw Exception('Það kom villa við að leita að bók.');
    }
  }
}
