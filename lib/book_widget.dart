import 'package:flutter/material.dart';
import 'package:librarycop_frontent/book_info_widget.dart';
import 'package:librarycop_frontent/use_cases/isbn_lookup_interactor.dart';

import 'entities/book.dart';

class BookWidget extends StatefulWidget {
  final String isbn;

  const BookWidget({required this.isbn, super.key});

  @override
  State<BookWidget> createState() => _BookWidgetState();
}

class _BookWidgetState extends State<BookWidget> {
  bool _saved = false;

  _BookWidgetState();

  @override
  Widget build(BuildContext context) {
    var futureWidget = getBookInfo(widget.isbn);
    return futureWidget;
  }

  FutureBuilder<Book> getBookInfo(String isbn) {
    ISBNLookupInteractor interactor = ISBNLookupInteractor(isbn: isbn);
    var book = interactor.getBookInformation();

    return FutureBuilder<Book>(
        future: book,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return BookInfoWidget(book: snapshot.data!, saved: _saved);
          } else if (snapshot.hasError) {
            return Text('${snapshot.error}');
          }

          // By default, show a loading spinner.
          return const CircularProgressIndicator();
        });
  }

  void _onPressed() {
    setState(() {
      _saved = _saved ? false : true;
    });
  }
}
