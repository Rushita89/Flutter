import 'dart:convert';
import 'package:http/http.dart' as http;

import 'product.dart';

const double inrPerUnit = 83;

// Fetch 20 products
Future<List<Product>> fetchProducts() async {
  final url = Uri.https(
    'dummyjson.com',
    '/products',
    {'limit': '20'},
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final Map<String, dynamic> data =
    jsonDecode(response.body);

    final List<dynamic> productList = data['products'];

    return productList
        .map((item) => Product.fromJson(item))
        .toList();
  } else {
    throw Exception('Failed to load products');
  }
}

// Search products
Future<List<Product>> searchProducts(String query) async {
  final url = Uri.https(
    'dummyjson.com',
    '/products/search',
    {
      'q': query,
      'limit': '20',
    },
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final Map<String, dynamic> data =
    jsonDecode(response.body);

    final List<dynamic> productList = data['products'];

    return productList
        .map((item) => Product.fromJson(item))
        .toList();
  } else {
    throw Exception('Failed to search products');
  }
}
