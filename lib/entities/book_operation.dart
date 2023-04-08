class BookOperation {
  final int id;
  final String name;
  final String? description;
  final String? method;
  final String? path;

  const BookOperation({
    required this.id,
    required this.name,
    this.description,
    this.method,
    this.path,
  });

  factory BookOperation.fromJson(Map<String, dynamic> json) {
    return BookOperation(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        method: json['method'],
        path: json['path']);
  }
}
