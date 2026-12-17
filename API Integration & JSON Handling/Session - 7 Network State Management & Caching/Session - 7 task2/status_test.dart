import 'product_api.dart';

Future<void> main() async {
  print('Searching phone...');
  await searchProducts('phone');

  print('Searching laptop...');
  await searchProducts('laptop');

  print('Searching phone again...');
  await searchProducts('phone');
}
