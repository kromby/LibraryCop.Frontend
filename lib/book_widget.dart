import 'package:flutter/material.dart';

import 'package:librarycop_frontent/book_operations_widget.dart';
import 'package:librarycop_frontent/use_cases/isbn_lookup_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';

import 'book_detail_widget.dart';
import 'entities/book.dart';

class BookWidget extends StatefulWidget {
  final String isbn;
  final Environment env;

  const BookWidget({required this.isbn, super.key, required this.env});

  @override
  State<BookWidget> createState() => _BookWidgetState();
}

class _BookWidgetState extends State<BookWidget> {
  bool _saved = false;
  //String buttonText = 'Taka bók út';
  String _message = '';

  _BookWidgetState();

  @override
  Widget build(BuildContext context) {
    var futureWidget = getBookInfo(widget.isbn);
    return futureWidget;
  }

  Widget getBookInfo(String isbn) {
    ISBNLookupInteractor interactor =
        ISBNLookupInteractor(env: widget.env, isbn: isbn);
    var book = interactor.getBookInformation();

    return FutureBuilder<Book>(
        future: book,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            if (snapshot.data!.publisher != '') {
              return Scaffold(
                appBar: AppBar(
                  // Here we take the value from the MyHomePage object that was created by
                  // the App.build method, and use it to set our appbar title.
                  title: const Text('Bókasapp'),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                ),
                body: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      BookDetailWidget(detail: snapshot.data!.detail),
                      Text('ISBN: ${snapshot.data!.isbn}'),
                      Text(_message,
                          style: Theme.of(context).textTheme.titleLarge),
                      BookOperationsWidget(
                        env: widget.env,
                        isbn: snapshot.data!.isbn,
                        operations: snapshot.data!.operations,
                        saved: _saved,
                        callback: _updateMessage,
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.all(20.0),
                      //   child: Container(
                      //     decoration: BoxDecoration(
                      //       borderRadius: BorderRadius.circular(15),
                      //       color: _saved
                      //           ? Theme.of(context).colorScheme.primary
                      //           : Theme.of(context).colorScheme.secondary,
                      //     ),
                      //     child: Center(
                      //       child: TextButton(
                      //         onPressed: _onPressed,
                      //         child: Padding(
                      //           padding: const EdgeInsets.all(10.0),
                      //           child: Text(
                      //             buttonText,
                      //             style: TextStyle(
                      //               color: _saved
                      //                   ? Theme.of(context)
                      //                       .colorScheme
                      //                       .onPrimary
                      //                   : Theme.of(context)
                      //                       .colorScheme
                      //                       .onSecondary,
                      //               fontSize: 30,
                      //               fontWeight: FontWeight.w500,
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // )
                    ]),
              );
            } else {
              return Column(children: [
                Text('Bók fannst ekki!',
                    style: Theme.of(context).textTheme.headlineSmall),
                Text('ISBN: ${snapshot.data!.isbn}'),
              ]);
            }
          } else if (snapshot.hasError) {
            return Text('${snapshot.error}');
          }

          // By default, show a loading spinner.
          return const CircularProgressIndicator();
        });
  }

  void _updateMessage(String msg) {
    setState(() {
      _message = msg;
    });
  }

  // void _onPressed() {
  //   setState(() {
  //     _saved = _saved ? false : true;
  //     buttonText = _saved ? 'Skila bók' : 'Taka bók';
  //   });
  // }
}
