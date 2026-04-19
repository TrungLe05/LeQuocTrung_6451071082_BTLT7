class News {
  final int id;
  final String title;
  final String body;

  News({
    required this.id,
    required this.title,
    required this.body,
  });

  factory News.fromMap(Map<String, dynamic> map) {
    return News(
      id: int.tryParse(map['id']?.toString() ?? '0') ?? 0,
      title: map['title']?.toString() ?? map['name']?.toString() ?? '',
      body: map['body']?.toString() ?? map['content']?.toString() ?? '',
    );
  }
}
