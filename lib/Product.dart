// --- MODEL SẢN PHẨM ---
class Product {
  final int? id;
  final String title;
  final String image;
  final double price;
  final int star;

  Product({this.id, required this.title, required this.image, required this.price, required this.star});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? 'https://via.placeholder.com/150',
      price: (json['price'] ?? 0).toDouble(),
      star: json['star'] ?? 5,
    );
  }
}
