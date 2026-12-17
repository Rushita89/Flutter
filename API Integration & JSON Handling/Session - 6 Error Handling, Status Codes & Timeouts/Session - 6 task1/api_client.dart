import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final int? statusCode;
  final String message;

  ApiException({
    this.statusCode,
    required this.message,
  });

  @override
  String toString() {
    return message;
  }
}

Future<http.Response> getChecked(Uri uri) async {
  final response = await http.get(uri);

  if (response.statusCode == 200) {
    return response;
  }

  final message = switch (response.statusCode) {
    400 => 'Bad request. Please check the information you entered.',
    401 => 'Unauthorized. Please log in to access this resource.',
    404 => 'Sorry, the requested resource was not found.',
    500 => 'Server error. Please try again later.',
    _ => 'Something went wrong. Status code: ${response.statusCode}',
  };

  throw ApiException(
    statusCode: response.statusCode,
    message: message,
  );
}
