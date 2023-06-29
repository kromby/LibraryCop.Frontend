import 'dart:convert';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:http/http.dart' as http;
import 'package:librarycop_frontent/entities/book_detail.dart';
import 'package:librarycop_frontent/entities/book_state.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:logger/logger.dart';

import '../entities/book.dart';
import 'jwt_interactor.dart';

class ISBNLookupInteractor {
  final String isbn;
  final Environment env;

  const ISBNLookupInteractor({required this.env, required this.isbn});

  Future<Book> getBookInformation() async {
    final String apiPath = env.apiPath;
    final String apiCode = env.apiCode;
    final Uri url = Uri.parse('$apiPath/books/$isbn?code=$apiCode');
    final Logger log = Logger();

    String jwt = await JWTInteractor().get();

    Map<String, String> headers = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
      'X-Custom-Authorization': 'token $jwt'
    };

    final response = await http.get(url, headers: headers);

    if (response.statusCode == 200) {
      try {
        log.d(response.body);
        await FirebaseCrashlytics.instance.log(response.body);
        return Book.fromJson(jsonDecode(response.body));
      } on Exception catch (e) {
        log.e(e);
        throw Exception('Upp kom villa við að lesa bók');
      }
    } else if (response.statusCode == 404) {
      log.d('Book $isbn not found');
      return Book(
          isbn: isbn,
          publisher: '',
          detail: const BookDetail(title: '', author: ''),
          operations: List.empty(),
          state: BookState(
              state: 0,
              stateName: 'Ekki til í bókasafni',
              lastChanged: DateTime.now(),
              lastChangedBy: '',
              lastChangedByName: ''));
    } else {
      log.e('Error retrieving book $isbn');
      throw Exception('Upp kom villa við að sækja bók');
    }
  }
}
