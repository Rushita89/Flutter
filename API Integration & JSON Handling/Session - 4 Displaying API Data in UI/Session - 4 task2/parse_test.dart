import 'dart:convert';
import 'product.dart';

void main() {
  const String rawJson = '''
  {
    "id": 1,
    "title": "Essence Mascara Lash Princess",
    "price": 9.99,
    "category": "beauty",
    "thumbnail": "https://dummyjson.com/image.jpg",
    "rating": 4.94,
    "tags": ["beauty", "mascara"],
    "brand": "Essence"
  }
  ''';

  final Map<String, dynamic> json =
  jsonDecode(rawJson);

  Product product = Product.fromJson(json);

  print('Product ID: ${product.id}');
  print('Title: ${product.title}');
  print('Price: ${product.price}');
  print('Category: ${product.category}');
  print('Rating: ${product.rating}');
  print('Tags: ${product.tags}');
  print('Brand: ${product.brand}');
}
