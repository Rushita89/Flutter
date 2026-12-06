import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class SavedScreen extends StatefulWidget {
  final bool isActive;

  const SavedScreen({
    super.key,
    required this.isActive,
  });

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  List<Map<String, dynamic>> savedItems = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchBookmarks(showLoading: false);
  }

  @override
  void didUpdateWidget(covariant SavedScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Refresh when the user opens the Saved tab.
    if (widget.isActive && !oldWidget.isActive) {
      fetchBookmarks();
    }
  }

  Future<void> fetchBookmarks({bool showLoading = true}) async {
    if (showLoading) {
      setState(() {
        isLoading = true;
      });
    }

    final data = await DBHelper.getBookmarks();

    if (!mounted) return;

    setState(() {
      savedItems = data;
      isLoading = false;
    });
  }

  Future<void> deleteBookmark(int id) async {
    await DBHelper.deleteBookmark(id);

    if (!mounted) return;

    setState(() {
      savedItems.removeWhere(
            (item) => item['id'] == id,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Bookmark deleted successfully'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (savedItems.isEmpty) {
      return const Center(
        child: Text(
          'No bookmarks saved yet',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: savedItems.length,
      itemBuilder: (context, index) {
        final food = savedItems[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.orange,
              child: Icon(
                Icons.favorite,
                color: Colors.white,
              ),
            ),

            title: Text(
              food['name'],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            subtitle: Text(
              '₹${food['price']}\n${food['description']}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            isThreeLine: true,

            trailing: IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
              onPressed: () {
                deleteBookmark(food['id']);
              },
            ),
          ),
        );
      },
    );
  }
}
