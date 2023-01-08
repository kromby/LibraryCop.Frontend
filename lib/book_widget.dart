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
  String buttonText = 'Taka bók út';

  _BookWidgetState();

  @override
  Widget build(BuildContext context) {
    var futureWidget = getBookInfo(widget.isbn);
    return futureWidget;
  }

  Widget getBookInfo(String isbn) {
    ISBNLookupInteractor interactor = ISBNLookupInteractor(isbn: isbn);
    var book = interactor.getBookInformation();

    return FutureBuilder<Book>(
        future: book,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Column(
              children: [
                const Divider(),
                if (snapshot.data!.title != '')
                  BookInfoWidget(book: snapshot.data!, saved: _saved)
                else
                  Text('Bók $isbn fannst ekki!',
                      style: Theme.of(context).textTheme.headline5),
                const Divider(),
                if (snapshot.data!.title != '')
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: _saved ? Colors.amber[600] : Colors.green[900],
                    ),
                    child: Center(
                      child: TextButton(
                        onPressed: _onPressed,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(
                            buttonText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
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
      buttonText = _saved ? 'Skila bók' : 'Taka bók út';
    });
  }
}
