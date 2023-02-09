import 'package:librarycop_frontent/entities/book_operation.dart';

class BookDetail {
  final String title;
  final String author;
  final int? publishYear;
  final String? description;
  final String? imageUrl;
  final String? link;
  final String? format;

  const BookDetail({
    required this.title,
    required this.author,
    this.publishYear,
    this.description,
    this.imageUrl,
    this.link,
    this.format,
  });

  factory BookDetail.fromJson(Map<String, dynamic> json) {
    return BookDetail(
        title: json['title'],
        author: json['author'],
        publishYear: json['publishYear'],
        description: json['description'],
        imageUrl: json['imageUrl'],
        link: json['link'],
        format: json['format']);
  }
}
