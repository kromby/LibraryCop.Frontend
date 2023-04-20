import 'package:flutter/material.dart';
import 'package:librarycop_frontent/entities/book_state.dart';

class BookStateWidget extends StatelessWidget {
  final String isbn;
  final BookState state;

  const BookStateWidget({super.key, required this.isbn, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Text(state.stateName),
                Text(state.lastChanged.toString().substring(0, 10))
              ],
            )),
      ],
    );
  }
}
