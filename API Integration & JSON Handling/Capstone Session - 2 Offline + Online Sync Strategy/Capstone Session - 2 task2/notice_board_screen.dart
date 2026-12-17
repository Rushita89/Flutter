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

  final List<Notice> postedNotices = [];

  bool isLoading = true;
  bool isOffline = false;

  String? errorMessage;
  DateTime? offlineSavedDate;

  int selectedTower = 1;

  @override
  void initState() {
    super.initState();
    loadNotices(1);
  }

  // Fetch notices from API and save them in SQLite
  Future<void> loadNotices(int userId) async {
    setState(() {
      selectedTower = userId;
      isLoading = true;
      errorMessage = null;
      isOffline = false;
      offlineSavedDate = null;
    });

    try {
      // Fetch notices from API
      final result = await fetchNotices(userId);

      // Save fetched notices in SQLite
      await NoticeDB.saveTower(userId, result);

      if (!mounted) return;

      setState(() {
        notices = [
          ...postedNotices,
          ...result,
        ];

        isLoading = false;
        isOffline = false;
      });
    } on ApiException catch (e) {
      // API failed: try loading notices from SQLite
      try {
        final savedNotices = await NoticeDB.loadTower(userId);

        if (!mounted) return;

        if (savedNotices.isNotEmpty) {
          setState(() {
            notices = [
              ...postedNotices,
              ...savedNotices,
            ];

            offlineSavedDate = savedNotices.first.savedAt;
            isOffline = true;
            isLoading = false;
            errorMessage = null;
          });
        } else {
          setState(() {
            notices = [];
            errorMessage = e.message;
            isLoading = false;
            isOffline = false;
          });
        }
      } catch (dbError) {
        if (!mounted) return;

        setState(() {
          notices = [];
          errorMessage = e.message;
          isLoading = false;
          isOffline = false;
        });
      }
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

  // Offline banner
  Widget offlineBanner() {
    if (!isOffline || offlineSavedDate == null) {
      return const SizedBox.shrink();
    }

    final date = offlineSavedDate!.toLocal();
    final formattedDate =
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.wifi_off,
            color: Colors.deepOrange,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Offline: showing notices saved on $formattedDate',
              style: const TextStyle(
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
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
              child: const Text('Try again'),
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

          // Tower buttons
          Row(
            children: [
              towerButton(1, 'Tower A'),
              towerButton(2, 'Tower B'),
              towerButton(3, 'Tower C'),
            ],
          ),

          // Main content
          Expanded(
            child: isLoading
                ? const Center(
              child: CircularProgressIndicator(),
            )
                : errorMessage != null
                ? errorWidget()
                : Column(
              children: [
                // Show offline banner when using SQLite
                offlineBanner(),

                Expanded(
                  child: notices.isEmpty
                      ? const Center(
                    child: Text(
                      'No notices available.',
                    ),
                  )
                      : ListView.builder(
                    itemCount: notices.length,
                    itemBuilder: (context, index) {
                      return noticeCard(
                        notices[index],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openNoticeForm,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
