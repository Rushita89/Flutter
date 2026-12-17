import 'dart:convert';
import 'package:http/http.dart' as http;

import 'product.dart';

// Currency conversion
const double inrPerUnit = 83;

// Fetch 30 products
Future<List<Product>> fetchProducts() async {
  final url = Uri.parse(
    'https://dummyjson.com/products?limit=30',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    // Decode JSON response
    Map<String, dynamic> data = jsonDecode(response.body);

    // Get products list
    List<dynamic> productsJson = data['products'];

    // Convert JSON into Product objects
    List<Product> products = productsJson
        .map((json) => Product.fromJson(json))
        .toList();

    return products;
  } else {
    throw Exception(
      'Failed to load products: ${response.statusCode}',
    );
  }
}

// Print catalogue summary
void printCatalogueSummary(List<Product> products) {
  print('\n========== CATALOGUE SUMMARY ==========');

  // Count products without brand
  int noBrandCount = products
      .where((product) => product.brand == null)
      .length;

  print('Total Products: ${products.length}');
  print('Products without brand: $noBrandCount');

  if (products.isNotEmpty) {
    // Find best-rated product
    Product bestProduct = products.reduce(
          (a, b) => a.rating > b.rating ? a : b,
    );

    print('\nBEST RATED PRODUCT');
    print('Title  : ${bestProduct.title}');
    print('Rating : ${bestProduct.rating}');
  }

  // Print all products with INR price
  print('\nALL PRODUCTS WITH INR PRICE');
  print('---------------------------------------');

  for (Product product in products) {
    double inrPrice = product.price * inrPerUnit;

    print(
      '${product.title} : ₹${inrPrice.toStringAsFixed(2)}',
    );
  }

  print('=======================================\n');
}

// Previous function: Fetch products using limit and skip
Future<void> fetchProductsPage({
  required int limit,
  required int skip,
}) async {
  try {
    final uri = Uri.https(
      'dummyjson.com',
      '/products',
      {
        'limit': '$limit',
        'skip': '$skip',
      },
    );

    print('\nFetching URL: $uri');

    final response = await http.get(uri);

    print('Status Code: ${response.statusCode}');

    String body = response.body;

    print('First 60 Characters:');
    print(body.length > 60 ? body.substring(0, 60) : body);

    print('--------------------------------');
  } catch (e) {
    print('Error fetching products: $e');
  }
}

// Previous function: Print raw product response
Future<void> fetchAndPrintProducts() async {
  try {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products?limit=10'),
    );

    print('Status Code: ${response.statusCode}');
    print('Body Length: ${response.body.length}');

    String body = response.body;

    print('First 150 Characters:');
    print(body.length > 150 ? body.substring(0, 150) : body);
  } catch (e) {
    print('Error fetching products: $e');
  }
}
