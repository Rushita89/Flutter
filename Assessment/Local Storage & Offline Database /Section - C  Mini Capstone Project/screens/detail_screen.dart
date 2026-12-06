import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Map<String, dynamic>? food;

  bool isBookmarked = false;
  bool isLoading = true;
  bool _checked = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_checked) {
      _checked = true;
      food = ModalRoute.of(context)!.settings.arguments
      as Map<String, dynamic>;

      checkBookmark();
    }
  }

  Future<void> checkBookmark() async {
    bool result = await DBHelper.isBookmarked(food!['name']);

    if (!mounted) return;

    setState(() {
      isBookmarked = result;
      isLoading = false;
    });
  }

  Future<void> toggleBookmark() async {
    if (food == null) return;

    if (isBookmarked) {
      await DBHelper.removeBookmark(food!['name']);
    } else {
      await DBHelper.addBookmark(food!);
    }

    if (!mounted) return;

    setState(() {
      isBookmarked = !isBookmarked;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isBookmarked
              ? 'Food added to bookmarks'
              : 'Bookmark removed successfully',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (food == null || isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Food Details')),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Details'),
        backgroundColor: Colors.orange,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.fastfood,
                size: 100,
                color: Colors.orange,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              food!['name'],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Price: ₹${food!['price']}',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              food!['description'],
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: toggleBookmark,
                icon: Icon(
                  isBookmarked
                      ? Icons.favorite
                      : Icons.favorite_border,
                ),
                label: Text(
                  isBookmarked
                      ? 'Remove Bookmark'
                      : 'Bookmark',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
