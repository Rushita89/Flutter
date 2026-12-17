import 'dart:async';
import 'dart:io';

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
  try {
    final response = await http
        .get(uri)
        .timeout(const Duration(seconds: 3));

    if (response.statusCode == 200) {
      return response;
    }

    String message;

    switch (response.statusCode) {
      case 400:
        message = 'Bad request. Please try again.';
        break;

      case 401:
        message = 'Unauthorized. Please log in again.';
        break;

      case 404:
        message = 'Not found. The requested resource does not exist.';
        break;

      case 500:
        message = 'Server error. Please try again later.';
        break;

      default:
        message =
        'Something went wrong. Status code: ${response.statusCode}';
    }

    throw ApiException(
      statusCode: response.statusCode,
      message: message,
    );
  } on TimeoutException {
    throw ApiException(
      message: 'The request took too long. Please try again.',
    );
  } on SocketException {
    throw ApiException(
      message:
      'No internet connection. Please check your internet and try again.',
    );
  } on http.ClientException {
    throw ApiException(
      message:
      'No internet connection. Please check your internet and try again.',
    );
  }
}
