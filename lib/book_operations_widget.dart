import 'package:flutter/material.dart';

import 'entities/book_operation.dart';

class BookOperationsWidget extends StatelessWidget {
  final List<BookOperation> operations;
  final bool saved;

  const BookOperationsWidget(
      {required this.operations, required this.saved, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      for (var operation in operations)
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: saved ? Colors.amber[600] : Colors.blueGrey[800],
            ),
            child: Center(
              child: TextButton(
                onPressed: _onPressed,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    operation.name,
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
        )
    ]);
  }

  void _onPressed() {
    // setState(() {
    //   _saved = _saved ? false : true;
    //   buttonText = _saved ? 'Skila bók' : 'Taka bók';
    // });
  }
}
