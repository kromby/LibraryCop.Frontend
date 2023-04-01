import 'package:flutter/material.dart';

import 'package:librarycop_frontent/entities/book_detail.dart';

class BookDetailWidget extends StatelessWidget {
  final BookDetail detail;

  const BookDetailWidget({required this.detail, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const SizedBox(height: 20),
      if (detail.imageUrl != null) Image.network(detail.imageUrl!, height: 300),
      const SizedBox(height: 20),
      Text(detail.title, style: Theme.of(context).textTheme.headlineSmall),
      Text(detail.author),
      const SizedBox(height: 20),
      if (detail.description != null) Text(detail.description!),
      if (detail.publishYear != null) Text("Útgáfuár: ${detail.publishYear!}"),
      if (detail.format != null) Text(detail.format!),
    ]);
  }
}
