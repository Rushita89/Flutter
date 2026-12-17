import 'package:flutter/material.dart';

import 'notice.dart';
import 'notice_api.dart';
import 'notice_form_screen.dart';
import 'api_client.dart';

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() =>
      _NoticeBoardScreenState();
}

class _NoticeBoardScreenState
    extends State<NoticeBoardScreen> {

  List<Notice> notices = [];

  // Notices posted during this app session.
  // These remain available when switching towers.
  final List<Notice> postedNotices = [];

  bool isLoading = true;

  String? errorMessage;

  // Selected tower: 1, 2 or 3.
  int selectedTower = 1;

  @override
  void initState() {
    super.initState();
    loadNotices(1);
  }

  // Load notices for selected tower.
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
        // Keep posted notices at the top for every tower.
        notices = [
          ...postedNotices,
          ...result,
        ];

        isLoading = false;
        errorMessage = null;
      });
    } on ApiException catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.message;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage =
        'Something went wrong. Please try again.';
      });
    }
  }

  // Open form and add new notice at the top.
  Future<void> openNoticeForm() async {
    final newNotice = await Navigator.push<Notice>(
      context,
      MaterialPageRoute(
        builder: (context) =>
        const NoticeFormScreen(),
      ),
    );

    if (newNotice != null && mounted) {
      setState(() {
        postedNotices.insert(0, newNotice);
        notices.insert(0, newNotice);
      });
    }
  }

  // Tower selection buttons.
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
            backgroundColor: isSelected
                ? Colors.blue
                : Colors.white,
            foregroundColor: isSelected
                ? Colors.white
                : Colors.blue,
            side: const BorderSide(
              color: Colors.blue,
              width: 1.5,
            ),
            padding: const EdgeInsets.symmetric(
              vertical: 12,
            ),
          ),
          child: Text(
            towerName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // Notice card.
  Widget noticeCard(Notice notice) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 8,
      ),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notice.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              notice.body,
              style: const TextStyle(
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Loading screen.
  Widget loadingView() {
    return const Expanded(
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  // Error screen.
  Widget errorView() {
    return Expanded(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 55,
              ),
              const SizedBox(height: 15),
              Text(
                errorMessage ??
                    'Something went wrong.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  loadNotices(selectedTower);
                },
                child: const Text('Try again'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Society Notice Board'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: isLoading
                ? null
                : () {
              loadNotices(selectedTower);
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh notices',
          ),
        ],
      ),

      body: Column(
        children: [
          // Tower buttons.
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                towerButton(1, 'Tower A'),
                towerButton(2, 'Tower B'),
                towerButton(3, 'Tower C'),
              ],
            ),
          ),

          // Loading, error or notices.
          if (isLoading)
            loadingView()
          else if (errorMessage != null)
            errorView()
          else if (notices.isEmpty)
              const Expanded(
                child: Center(
                  child: Text('No notices available'),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: notices.length,
                  itemBuilder: (context, index) {
                    return noticeCard(notices[index]);
                  },
                ),
              ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openNoticeForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}
