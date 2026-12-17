import 'package:http/http.dart' as http;

// Fetch products using limit and skip
Future<void> fetchProductsPage({
  required int limit,
  required int skip,
}) async {
  try {
    // Build URL with query parameters
    final uri = Uri.https(
      'dummyjson.com',
      '/products',
      {
        'limit': '$limit',
        'skip': '$skip',
      },
    );

    print('\nFetching URL: $uri');

    // Send GET request
    final response = await http.get(uri);

    // Print status code
    print('Status Code: ${response.statusCode}');

    // Print first 60 characters
    print('First 60 Characters:');

    String body = response.body;

    if (body.length > 60) {
      print(body.substring(0, 60));
    } else {
      print(body);
    }

    print('--------------------------------');
  } catch (e) {
    print('Error fetching products: $e');
  }
}

// Previous function
Future<void> fetchAndPrintProducts() async {
  try {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products?limit=10'),
    );

    print('Status Code: ${response.statusCode}');
    print('Body Length: ${response.body.length}');

    print('First 150 Characters:');

    String body = response.body;

    if (body.length > 150) {
      print(body.substring(0, 150));
    } else {
      print(body);
    }
  } catch (e) {
    print('Error fetching products: $e');
  }
}
