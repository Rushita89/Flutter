  import 'dart:convert';

import 'package:http/http.dart' as http;

import 'product.dart';
import 'api_client.dart';

// Currency conversion rate
const double inrPerUnit = 83;

// Fetch all products
Future<List<Product>> fetchProducts() async {
  final uri = Uri.parse(
    'https://dummyjson.com/products?limit=30',
  );

  final http.Response response = await getChecked(uri);

  final Map<String, dynamic> data =
  jsonDecode(response.body);

  final List productsJson = data['products'];

  return productsJson
      .map((item) => Product.fromJson(item))
      .toList();
}

// Search products
Future<List<Product>> searchProducts(String query) async {
  final uri = Uri.https(
    'dummyjson.com',
    '/products/search',
    {
      'q': query,
    },
  );

  final http.Response response = await getChecked(uri);

  final Map<String, dynamic> data =
  jsonDecode(response.body);

  final List productsJson = data['products'];

  return productsJson
      .map((item) => Product.fromJson(item))
      .toList();
}
