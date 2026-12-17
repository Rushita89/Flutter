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
  bool isSyncing = false;

  String? errorMessage;
  DateTime? lastSynced;

  int selectedTower = 1;

  @override
  void initState() {
    super.initState();
    loadNotices(1);
  }

  // Format saved date and time
  String formatDateTime(DateTime date) {
    final localDate = date.toLocal();

    final day = localDate.day.toString().padLeft(2, '0');
    final month = localDate.month.toString().padLeft(2, '0');
    final year = localDate.year;

    final hour = localDate.hour.toString().padLeft(2, '0');
    final minute = localDate.minute.toString().padLeft(2, '0');

    return '$day/$month/$year $hour:$minute';
  }

  // Load notices from API.
  // If API fails, load saved notices from SQLite.
  Future<void> loadNotices(int userId) async {
    setState(() {
      selectedTower = userId;
      isLoading = true;
      errorMessage = null;
      isOffline = false;
    });

    try {
      final result = await fetchNotices(userId);

      await NoticeDB.saveTower(userId, result);

      // Read back saved timestamp from SQLite
      final savedNotices = await NoticeDB.loadTower(userId);

      if (!mounted) return;

      setState(() {
        notices = [
          ...postedNotices,
          ...savedNotices,
        ];

        lastSynced = savedNotices.isNotEmpty
            ? savedNotices.first.savedAt
            : null;

        isOffline = false;
        isLoading = false;
        errorMessage = null;
      });
    } on ApiException catch (e) {
      try {
        final savedNotices = await NoticeDB.loadTower(userId);

        if (!mounted) return;

        if (savedNotices.isNotEmpty) {
          setState(() {
            notices = [
              ...postedNotices,
              ...savedNotices,
            ];

            lastSynced = savedNotices.first.savedAt;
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
            lastSynced = null;
          });
        }
      } catch (_) {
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

  // Refresh selected tower and update SQLite
  Future<void> syncSelectedTower() async {
    if (isSyncing || isLoading) return;

    setState(() {
      isSyncing = true;
    });

    try {
      // Fetch fresh notices for selected tower
      final freshNotices = await fetchNotices(selectedTower);

      // Replace old database rows with fresh rows
      await NoticeDB.saveTower(selectedTower, freshNotices);

      // Read saved notices and updated saved date
      final savedNotices =
      await NoticeDB.loadTower(selectedTower);

      if (!mounted) return;

      setState(() {
        notices = [
          ...postedNotices,
          ...savedNotices,
        ];

        lastSynced = savedNotices.isNotEmpty
            ? savedNotices.first.savedAt
            : null;

        isOffline = false;
        isSyncing = false;
        errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      // Do not change old notices or last sync time
      setState(() {
        isSyncing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not sync. Showing saved notices.',
          ),
        ),
      );
    }
  }

  // Add a new notice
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

  // Tower buttons
  Widget towerButton(int towerId, String towerName) {
    final bool isSelected = selectedTower == towerId;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: OutlinedButton(
          onPressed: isLoading || isSyncing
              ? null
              : () => loadNotices(towerId),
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

  // Last synced information
  Widget lastSyncedWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.access_time,
            size: 18,
            color: Colors.grey,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              lastSynced == null
                  ? 'Last synced: Not yet synced'
                  : 'Last synced: ${formatDateTime(lastSynced!)}',
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ),
          if (isSyncing)
            const SizedBox(
              height: 18,
              width: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            ),
        ],
      ),
    );
  }

  // Offline banner
  Widget offlineBanner() {
    if (!isOffline) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.wifi_off,
            color: Colors.deepOrange,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Offline: showing saved notices',
              style: TextStyle(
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
            Text(notice.body),
          ],
        ),
      ),
    );
  }

  // Error screen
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
          // Refresh / Sync button
          IconButton(
            onPressed: isLoading || isSyncing
                ? null
                : syncSelectedTower,
            tooltip: 'Sync notices',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Column(
        children: [
          const SizedBox(height: 12),

          // Tower selection
          Row(
            children: [
              towerButton(1, 'Tower A'),
              towerButton(2, 'Tower B'),
              towerButton(3, 'Tower C'),
            ],
          ),

          // Last synced time
          lastSyncedWidget(),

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
