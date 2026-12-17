import 'package:flutter/material.dart';

import 'api_fact_sheet.dart' show apiCalls, statusMeaning;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'API Request Log',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
      ),
      home: const ApiRequestLogScreen(),
    );
  }
}

class ApiRequestLogScreen extends StatelessWidget {
  const ApiRequestLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'API Request Log',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E3C72),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: apiCalls.length,
        itemBuilder: (context, index) {
          final request = apiCalls[index]['Request'];
          final response = apiCalls[index]['Response'];

          final String method = request['Method'];
          final String url = request['Full URL'];

          final int statusCode = response['Status Code'];

          final String meaning = statusMeaning(statusCode);

          // Chip color based on status code
          final Color statusColor =
          statusCode >= 200 && statusCode < 300
              ? Colors.green
              : statusCode >= 400 && statusCode < 500
              ? Colors.orange
              : Colors.grey;

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // API Call Number
                  Text(
                    'API CALL ${index + 1}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E3C72),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Method
                  Row(
                    children: [
                      const Icon(
                        Icons.send,
                        size: 20,
                        color: Colors.blue,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        method,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Full URL
                  const Text(
                    'Request URL',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 5),

                  SelectableText(
                    url,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Divider(),

                  // Status Code and Chip
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Status Code',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),

                      Chip(
                        label: Text(
                          '$statusCode',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        backgroundColor: statusColor,
                      ),
                    ],
                  ),

                  // Status Meaning
                  Text(
                    'Meaning: $meaning',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
