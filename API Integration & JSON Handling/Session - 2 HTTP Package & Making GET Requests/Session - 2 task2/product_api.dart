import 'package:http/http.dart' as http;

Future<void> fetchAndPrintProducts() async {
  try {
    // Send GET request
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products?limit=10'),
    );

    // Print response status code
    print('Status Code: ${response.statusCode}');

    // Print response body length
    print('Body Length: ${response.body.length}');

    // Print first 150 characters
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
