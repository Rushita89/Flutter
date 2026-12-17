class Product {
  int id;
  String title;
  double price;
  String category;
  String thumbnail;

  // Constructor
  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.thumbnail,
  });

  // Factory constructor to convert JSON into Product object
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      category: json['category'],
      thumbnail: json['thumbnail'],
    );
  }
}
