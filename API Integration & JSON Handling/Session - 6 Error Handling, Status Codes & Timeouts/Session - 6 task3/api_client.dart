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

    final message = switch (response.statusCode) {
      400 =>
      'Bad request. Please check the information you entered.',
      401 =>
      'Unauthorized. Please log in to access this resource.',
      404 =>
      'Sorry, the requested resource was not found.',
      500 =>
      'Server error. Please try again later.',
      _ =>
      'Something went wrong. Status code: ${response.statusCode}',
    };

    throw ApiException(
      statusCode: response.statusCode,
      message: message,
    );
  } on TimeoutException {
    throw ApiException(
      message:
      'The request took too long. Please try again later.',
    );
  } on SocketException {
    throw ApiException(
      message:
      'Unable to connect to the server. Please check your internet connection or server address.',
    );
  } on http.ClientException {
    throw ApiException(
      message:
      'A network error occurred. Please check your internet connection and try again.',
    );
  }
}
