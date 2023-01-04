import 'package:flutter/material.dart';

import 'entities/book.dart';

class BookInfoWidget extends StatelessWidget {
  final Book book;
  final bool saved;

  const BookInfoWidget({required this.book, required this.saved, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(children: [
        const Divider(),
        Text(book.title, style: Theme.of(context).textTheme.headline5),
        if (book.imageUrl != null) Image.network(book.imageUrl!, height: 300),
        const Divider(),
        Text(book.author),
        Text('ISBN: ${book.isbn}'),
      ]),
    );
  }
}
