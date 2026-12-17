import 'dart:convert';

import 'package:http/http.dart' as http;

import 'notice.dart';

// Fetch notices from JSONPlaceholder
Future<List<Notice>> fetchNotices(int userId) async {
  final uri = Uri.https(
    'jsonplaceholder.typicode.com',
    '/posts',
    {
      'userId': userId.toString(),
    },
  );

  final response = await http.get(uri);

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);

    return data.map((item) {
      return Notice.fromJson(item);
    }).toList();
  } else {
    throw Exception(
      'Failed to load notices. Status code: ${response.statusCode}',
    );
  }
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
