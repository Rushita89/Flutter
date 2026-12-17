import 'package:flutter/material.dart';

import 'notice.dart';
import 'notice_api.dart';
import 'notice_db.dart';
import 'notice_form_screen.dart';
import 'api_client.dart';

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() =>
      _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
  List<Notice> notices = [];

  // Notices posted during the current app session
  final List<Notice> postedNotices = [];

  bool isLoading = true;
  String? errorMessage;

  int selectedTower = 1;

  @override
  void initState() {
    super.initState();
    loadNotices(1);
  }

  // Fetch notices from API
  Future<void> loadNotices(int userId) async {
    setState(() {
      selectedTower = userId;
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await fetchNotices(userId);

      if (!mounted) return;

      setState(() {
        notices = [
          ...postedNotices,
          ...result,
        ];
        isLoading = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.message;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Something went wrong. Please try again.';
        isLoading = false;
      });
    }
  }

  // Open add notice screen
  Future<void> openNoticeForm() async {
    final Notice? newNotice = await Navigator.push<Notice>(
      context,
      MaterialPageRoute(
        builder: (context) => const NoticeFormScreen(),
      ),
    );

    if (newNotice != null && mounted) {
      setState(() {
        postedNotices.insert(0, newNotice);
        notices.insert(0, newNotice);
      });
    }
  }

  // Test SQLite: save Tower A and print row count
  Future<void> testSaveTowerA() async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Saving Tower A notices...'),
        ),
      );

      // Fetch Tower A notices
      final towerANotices = await fetchNotices(1);

      // Save notices in SQLite
      await NoticeDB.saveTower(1, towerANotices);

      // Load saved notices from SQLite
      final savedNotices = await NoticeDB.loadTower(1);

      // Print row count
      debugPrint(
        'Tower A stored row count: ${savedNotices.length}',
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Tower A saved successfully! Rows: ${savedNotices.length}',
          ),
        ),
      );
    } catch (e) {
      debugPrint('Database error: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Database error: $e'),
        ),
      );
    }
  }

  // Tower selection button
  Widget towerButton(int towerId, String towerName) {
    final bool isSelected = selectedTower == towerId;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: OutlinedButton(
          onPressed: isLoading
              ? null
              : () {
            loadNotices(towerId);
          },
          style: OutlinedButton.styleFrom(
            backgroundColor:
            isSelected ? Colors.blue : Colors.white,
            foregroundColor:
            isSelected ? Colors.white : Colors.blue,
            side: const BorderSide(color: Colors.blue),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: Text(towerName),
        ),
      ),
    );
  }

  // Notice card
  Widget noticeCard(Notice notice) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notice.title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              notice.body,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // Loading widget
  Widget loadingWidget() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  // Error widget
  Widget errorWidget() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 45,
            ),
            const SizedBox(height: 10),
            Text(
              errorMessage ?? 'Something went wrong.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () => loadNotices(selectedTower),
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Society Notice Board'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: isLoading
                ? null
                : () => loadNotices(selectedTower),
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh notices',
          ),
        ],
      ),

      body: Column(
        children: [
          const SizedBox(height: 12),

          // Tower selection buttons
          Row(
            children: [
              towerButton(1, 'Tower A'),
              towerButton(2, 'Tower B'),
              towerButton(3, 'Tower C'),
            ],
          ),

          const SizedBox(height: 12),

          // SQLite test button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: testSaveTowerA,
                icon: const Icon(Icons.storage),
                label: const Text('Test Save Tower A'),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Notices list
          Expanded(
            child: isLoading
                ? loadingWidget()
                : errorMessage != null
                ? errorWidget()
                : notices.isEmpty
                ? const Center(
              child: Text('No notices available.'),
            )
                : ListView.builder(
              itemCount: notices.length,
              itemBuilder: (context, index) {
                return noticeCard(notices[index]);
              },
            ),
          ),
        ],
      ),

      // Add notice button
      floatingActionButton: FloatingActionButton(
        onPressed: openNoticeForm,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
