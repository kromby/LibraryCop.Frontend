class Book {
  final String isbn;
  final String title;
  final String author;
  final String? imageUrl;
  final String? link;

  const Book(
      {required this.isbn,
      required this.title,
      required this.author,
      this.imageUrl,
      this.link});

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
        isbn: json['isbn'],
        title: json['title'],
        author: json['author'],
        imageUrl: json['imageUrl'],
        link: json['link']);
  }
}
