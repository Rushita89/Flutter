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

// Search products with cache and force refresh
Future<List<Product>> searchProducts(
    String query, {
      bool forceRefresh = false,
    }) async {
  // Convert query to lowercase
  final String searchKey = query.trim().toLowerCase();

  // Get cached result
  final CachedResult? cachedResult =
  ProductCache.cache[searchKey];

  // Check cache if forceRefresh is false
  if (!forceRefresh &&
      cachedResult != null &&
      DateTime.now().difference(cachedResult.savedAt) <
          const Duration(minutes: 2)) {

    print('CACHE HIT: $searchKey');

    return cachedResult.products;
  }

  // Make API request
  print('NETWORK: $searchKey');

  final uri = Uri.https(
    'dummyjson.com',
    '/products/search',
    {
      'q': searchKey,
    },
  );

  final http.Response response = await getChecked(uri);

  // Decode JSON response
  final Map<String, dynamic> data =
  jsonDecode(response.body);

  final List productsJson = data['products'];

  // Convert JSON into Product objects
  final List<Product> products = productsJson
      .map((item) => Product.fromJson(item))
      .toList();

  // Update cache
  ProductCache.cache[searchKey] = CachedResult(
    products: products,
    savedAt: DateTime.now(),
  );

  return products;
}
