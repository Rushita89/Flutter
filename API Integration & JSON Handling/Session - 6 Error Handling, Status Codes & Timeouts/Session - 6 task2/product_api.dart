import 'dart:convert';

import 'api_client.dart';
import 'product.dart';

Future<List<Product>> fetchProducts() async {
  final uri = Uri.parse(
    'https://dummyjson.com/products?limit=30',
  );

  final response = await getChecked(uri);

  final data = jsonDecode(response.body);

  final List products = data['products'];

  return products
      .map((item) => Product.fromJson(item))
      .toList();
}

Future<List<Product>> searchProducts(String query) async {
  final uri = Uri.parse(
    'https://dummyjson.com/products/search?q=$query',
  );

  final response = await getChecked(uri);

  final data = jsonDecode(response.body);

  final List products = data['products'];

  return products
      .map((item) => Product.fromJson(item))
      .toList();
}
