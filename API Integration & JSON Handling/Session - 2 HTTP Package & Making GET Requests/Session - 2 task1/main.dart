import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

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

class ApiRequestLogScreen extends StatefulWidget {
  const ApiRequestLogScreen({super.key});

  @override
  State<ApiRequestLogScreen> createState() =>
      _ApiRequestLogScreenState();
}

class _ApiRequestLogScreenState
    extends State<ApiRequestLogScreen> {

  int taps = 0;

  int elapsedMilliseconds = 0;

  bool isLoading = false;

  String resultMessage = 'No products loaded yet';

  // Counter button function
  void increaseCounter() {
    setState(() {
      taps++;
    });
  }

  // Load products using HTTP GET
  Future<void> loadProducts() async {
    setState(() {
      isLoading = true;
      resultMessage = 'Loading products...';
    });

    // Start stopwatch
    Stopwatch stopwatch = Stopwatch();
    stopwatch.start();

    try {
      final response = await http.get(
        Uri.parse(
          'https://dummyjson.com/products?limit=30&delay=2000',
        ),
      );

      // Stop stopwatch
      stopwatch.stop();

      // Check whether widget is still mounted
      if (!mounted) return;

      setState(() {
        elapsedMilliseconds = stopwatch.elapsedMilliseconds;

        if (response.statusCode == 200) {
          resultMessage = 'Products loaded successfully!';
        } else {
          resultMessage =
          'Request failed: ${response.statusCode}';
        }

        isLoading = false;
      });
    } catch (e) {
      stopwatch.stop();

      if (!mounted) return;

      setState(() {
        elapsedMilliseconds = stopwatch.elapsedMilliseconds;
        resultMessage = 'Error: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'API Request Log',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E3C72),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // Counter Section
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  const Text(
                    'Counter',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: increaseCounter,
                    child: Text('Taps: $taps'),
                  ),

                ],
              ),
            ),
          ),

          const SizedBox(height: 15),

          // Load Products Section
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  const Text(
                    'Load Products',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  ElevatedButton.icon(
                    onPressed: isLoading ? null : loadProducts,
                    icon: const Icon(Icons.download),
                    label: const Text('Load products'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3C72),
                      foregroundColor: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 12),

                  if (isLoading)
                    const CircularProgressIndicator(),

                  const SizedBox(height: 10),

                  Text(
                    'Fetched in $elapsedMilliseconds ms',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    resultMessage,
                    textAlign: TextAlign.center,
                  ),

                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'API REQUEST DETAILS',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E3C72),
            ),
          ),

          const SizedBox(height: 12),

          // Display three API Cards
          ...List.generate(apiCalls.length, (index) {

            final request = apiCalls[index]['Request'];
            final response = apiCalls[index]['Response'];

            final String method = request['Method'];
            final String url = request['Full URL'];

            final int statusCode =
            response['Status Code'];

            final String meaning =
            statusMeaning(statusCode);

            final Color statusColor =
            statusCode >= 200 && statusCode < 300
                ? Colors.green
                : statusCode >= 400 && statusCode < 500
                ? Colors.orange
                : Colors.grey;

            return Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      'API CALL ${index + 1}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E3C72),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        const Icon(
                          Icons.send,
                          color: Colors.blue,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          method,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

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
                      style: const TextStyle(fontSize: 13),
                    ),

                    const Divider(height: 25),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [

                        const Text(
                          'Status Code',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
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

                    Text(
                      'Meaning: $meaning',
                      style: const TextStyle(fontSize: 14),
                    ),

                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
