import 'api_client.dart';

Future<void> main() async {
  final urls = [
    'https://dummyjson.invalid/products',
    'https://dummyjson.com/products?delay=5000',
  ];

  for (final url in urls) {
    print('Testing URL: $url');

    try {
      await getChecked(Uri.parse(url));

      print('Request successful!');
    } on ApiException catch (e) {
      print('Error Message: ${e.message}');
    }

    print('---------------------------');
  }
}
