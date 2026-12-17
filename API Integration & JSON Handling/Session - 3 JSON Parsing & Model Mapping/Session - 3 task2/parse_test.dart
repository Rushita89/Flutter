import 'dart:convert';

import 'product.dart';

void main() {
  // API response stored in a raw triple-quoted String
  String responseBody = r'''
{
  "id": 1,
  "title": "Essence Mascara Lash Princess",
  "price": 9.99,
  "category": "beauty",
  "thumbnail": "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp"
}
''';

  // Decode JSON String into Map
  Map<String, dynamic> jsonData = jsonDecode(responseBody);

  // Create Product object
  Product product = Product.fromJson(jsonData);

  // Print all five fields
  print('========== PRODUCT DETAILS ==========');

  print('ID        : ${product.id}');
  print('Title     : ${product.title}');
  print('Price     : ${product.price}');
  print('Category  : ${product.category}');
  print('Thumbnail : ${product.thumbnail}');

  print('=====================================');
}
