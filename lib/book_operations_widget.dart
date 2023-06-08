import 'package:flutter/material.dart';

import 'package:librarycop_frontent/use_cases/library_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:logger/logger.dart';

import 'entities/book_operation.dart';

class BookOperationsWidget extends StatelessWidget {
  final String isbn;
  final List<BookOperation> operations;
  final bool saved;
  final Environment env;
  final Function callback;
  final Logger log = Logger();

  static const List<int> supportedOperations = [1, 2, 3];

  BookOperationsWidget(
      {required this.operations,
      required this.saved,
      super.key,
      required this.isbn,
      required this.env,
      required this.callback});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      for (var operation in operations)
        if (supportedOperations.contains(operation.id))
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: saved
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.secondary,
              ),
              child: Center(
                child: TextButton(
                  onPressed: () {
                    _onPressed(operation);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      operation.name,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
    ]);
  }

  void _onPressed(BookOperation operation) {
    String operationName = operation.name;
    log.d('isbn: $isbn operation: $operationName');

    var interactor = LibraryInteractor(env);

    if (operation.id == 1) /* Skrá bók - Register book */ {
      interactor.addBook(isbn, operation.method!, operation.path!).then((_) {
        callback('Bók skráð í bókasafnið þitt!');
      }).onError((error, stackTrace) {
        callback(error.toString());
      });
    } else if (operation.id == 2) /* Taka út - borrow */ {
      interactor.borrowBook(isbn, operation.method!, operation.path!).then((_) {
        callback('Þú er með bók lánaða, passaðu hana!');
      }).onError((error, stackTrace) {
        callback(error.toString());
      });
    } else if (operation.id == 3) /* Skila - return */ {
      interactor.borrowBook(isbn, operation.method!, operation.path!).then((_) {
        callback('Takk fyrir að skila bókinni!');
      }).onError((error, stackTrace) {
        callback(error.toString());
      });
    }

    // setState(() {
    //   _saved = _saved ? false : true;
    //   buttonText = _saved ? 'Skila bók' : 'Taka bók';
    // });
  }
}
