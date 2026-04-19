class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
  });

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: int.tryParse(map['id']?.toString() ?? '0') ?? 0,
      title: map['title']?.toString() ?? map['name']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      price: double.tryParse(map['price']?.toString() ?? '0') ?? 0.0,
      thumbnail: map['thumbnail']?.toString() ?? map['avatar']?.toString() ?? map['image']?.toString() ?? '',
    );
  }
}
