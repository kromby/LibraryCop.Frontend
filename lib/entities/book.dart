import 'dart:convert';

import 'package:librarycop_frontent/entities/book_detail.dart';
import 'package:librarycop_frontent/entities/book_operation.dart';
import 'package:librarycop_frontent/entities/book_state.dart';

class Book {
  final String isbn;
  final String publisher;
  final BookDetail detail;
  final List<BookOperation> operations;
  final BookState state;

  const Book(
      {required this.isbn,
      required this.publisher,
      required this.detail,
      required this.operations,
      required this.state});

  factory Book.fromJson(Map<String, dynamic> json) {
    var jsonList = json['operations'] as List;
    List<BookOperation> ops =
        jsonList.map((op) => BookOperation.fromJson(op)).toList();

    return Book(
        isbn: json['isbn'],
        publisher: json['publisher'],
        detail: BookDetail.fromJson(json['detail']),
        operations: ops,
        state: BookState.fromJson(json['state']));
  }
}
