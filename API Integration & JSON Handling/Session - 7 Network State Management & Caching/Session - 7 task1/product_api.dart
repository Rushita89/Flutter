import 'dart:convert';

import 'package:http/http.dart' as http;

import 'product.dart';
import 'api_client.dart';
import 'product_cache.dart';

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

// Search products with 2-minute cache
Future<List<Product>> searchProducts(String query) async {
  final String searchKey = query.trim().toLowerCase();

  // Check whether cached data exists
  final CachedResult? cachedResult =
  ProductCache.cache[searchKey];

  // Check whether cached data is still fresh
  if (cachedResult != null &&
      DateTime.now().difference(cachedResult.savedAt) <
          const Duration(minutes: 2)) {

    print('CACHE HIT: $searchKey');

    return cachedResult.products;
  }

  // If cache is missing or expired, call API
  print('NETWORK: $searchKey');

  final uri = Uri.https(
    'dummyjson.com',
    '/products/search',
    {
      'q': searchKey,
    },
  );

  final http.Response response = await getChecked(uri);

  final Map<String, dynamic> data =
  jsonDecode(response.body);

  final List productsJson = data['products'];

  final List<Product> products = productsJson
      .map((item) => Product.fromJson(item))
      .toList();

  // Save API result in cache
  ProductCache.cache[searchKey] = CachedResult(
    products: products,
    savedAt: DateTime.now(),
  );

  return products;
}
