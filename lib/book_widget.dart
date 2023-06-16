import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:librarycop_frontent/book_create_widget.dart';

import 'package:librarycop_frontent/book_operations_widget.dart';
import 'package:librarycop_frontent/book_state_widget.dart';
import 'package:librarycop_frontent/use_cases/isbn_lookup_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:logger/logger.dart';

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
  final bool _saved = false;
  final Logger log = Logger();
  //String buttonText = 'Taka bók út';
  String _message = '';

  _BookWidgetState();

  @override
  Widget build(BuildContext context) {
    var futureWidget = getBookInfo(widget.isbn);
    return futureWidget;
  }

  Widget getBookInfo(String isbn) {
    FirebaseAnalytics analytics = FirebaseAnalytics.instance;
    FirebaseCrashlytics crashlytics = FirebaseCrashlytics.instance;

    ISBNLookupInteractor interactor =
        ISBNLookupInteractor(env: widget.env, isbn: isbn);
    var book = interactor.getBookInformation();
    log.d('Book $isbn retrieved');

    book.then((value) {
      analytics.logSelectItem(
        itemListId: isbn,
        itemListName: value.detail.title,
      );
    });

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
                body: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BookDetailWidget(detail: snapshot.data!.detail),
                        Text('ISBN: ${snapshot.data!.isbn}'),
                        Text(_message,
                            style: Theme.of(context).textTheme.titleLarge),
                        BookStateWidget(
                            isbn: snapshot.data!.isbn,
                            state: snapshot.data!.state),
                        BookOperationsWidget(
                          env: widget.env,
                          isbn: snapshot.data!.isbn,
                          operations: snapshot.data!.operations,
                          saved: _saved,
                          callback: _updateMessage,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            } else {
              crashlytics.log('Book $isbn not found');
              log.w('Book $isbn not found');
              return Scaffold(
                appBar: AppBar(
                  title: const Text('Bókasapp'),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                ),
                body: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Bók fannst ekki!',
                            style: Theme.of(context).textTheme.headlineSmall),
                        Text('ISBN: ${snapshot.data!.isbn}'),
                        const SizedBox(
                          height: 50,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                            child: Center(
                              child: TextButton(
                                onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => BookCreateWidget(
                                          env: widget.env,
                                          isbn: snapshot.data!.isbn)));
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Text(
                                    'Skrá bók',
                                    style: TextStyle(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      fontSize: 30,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          } else if (snapshot.hasError) {
            crashlytics.recordError(snapshot.error, snapshot.stackTrace);
            log.e('Error retrieving book $isbn, $snapshot');
            return Scaffold(
              appBar: AppBar(
                title: const Text('Bókasapp'),
                backgroundColor: Theme.of(context).colorScheme.primary,
              ),
              body: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Upp kom villa!',
                          style: Theme.of(context).textTheme.headlineSmall),
                      Text(snapshot.error
                          .toString()
                          .replaceFirst('Exception: ', ''))
                    ],
                  ),
                ),
              ),
            );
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
}
