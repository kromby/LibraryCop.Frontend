class BookOperation {
  final int id;
  final String name;
  final String? description;
  final String? path;

  const BookOperation({
    required this.id,
    required this.name,
    this.description,
    this.path,
  });

  factory BookOperation.fromJson(Map<String, dynamic> json) {
    return BookOperation(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        path: json['path']);
  }
}
