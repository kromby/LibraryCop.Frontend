import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:librarycop_frontent/entities/book_detail.dart';

import '../entities/book.dart';

class ISBNLookupInteractor {
  final String isbn;
  final String apiPath;
  final String apiCode;

  const ISBNLookupInteractor(
      {required this.apiPath, required this.apiCode, required this.isbn});

  Future<Book> getBookInformation() async {
    final response = await http.get(Uri.parse(
        'https://func-librarycop.azurewebsites.net/api/books/$isbn?code=Wb9ypCEzEOF0oHhyU51OVP4lmbqd6hkN-GAihyOzvCwZAzFu4GmSWw=='));

    if (response.statusCode == 200) {
      return Book.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 404) {
      return Book(
          isbn: isbn,
          publisher: '',
          detail: const BookDetail(title: '', author: ''),
          operations: List.empty());
    } else {
      throw Exception('Upp kom villa við að sækja bók');
    }
  }
}
