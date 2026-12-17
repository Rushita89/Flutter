import 'dart:convert';

import 'package:http/http.dart' as http;

import 'notice.dart';
import 'api_client.dart';

// Fetch notices for selected tower
Future<List<Notice>> fetchNotices(int userId) async {
  final uri = Uri.https(
    'jsonplaceholder.typicode.com',
    '/posts',
    {
      'userId': '$userId',
    },
  );

  final response = await getChecked(uri);

  final List<dynamic> data = jsonDecode(response.body);

  return data.map((item) {
    return Notice.fromJson(item);
  }).toList();
}

// Create a new notice
Future<Notice> createNotice(
    String title,
    String body,
    ) async {
  final uri = Uri.https(
    'jsonplaceholder.typicode.com',
    '/posts',
  );

  final response = await http.post(
    uri,
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode({
      'title': title,
      'body': body,
      'userId': 1,
    }),
  );

  if (response.statusCode == 201) {
    final Map<String, dynamic> data =
    jsonDecode(response.body);

    return Notice.fromJson(data);
  } else {
    throw Exception(
      'Failed to post notice. Status code: ${response.statusCode}',
    );
  }
}
