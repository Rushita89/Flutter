import 'package:flutter/material.dart';
import 'notice_form_screen.dart';

class Notice {
  int id;
  String title;
  String body;

  Notice({
    required this.id,
    required this.title,
    required this.body,
  });

  factory Notice.fromJson(Map<String, dynamic> json) {
    return Notice(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }
}

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() =>
      _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {

  List<Notice> notices = [
    Notice(
      id: 1,
      title: 'Water Supply Notice',
      body: 'Water supply will be unavailable tomorrow from 10 AM to 2 PM.',
    ),
    Notice(
      id: 2,
      title: 'Society Meeting',
      body: 'All residents are requested to attend the society meeting on Sunday.',
    ),
    Notice(
      id: 3,
      title: 'Parking Guidelines',
      body: 'Please park your vehicles only in your allotted parking spaces.',
    ),
  ];

  // Open form and receive new notice
  Future<void> openNoticeForm() async {
    final Notice? newNotice =
    await Navigator.push<Notice>(
      context,
      MaterialPageRoute(
        builder: (context) => const NoticeFormScreen(),
      ),
    );

    if (!mounted) return;

    if (newNotice != null) {
      setState(() {
        notices.insert(0, newNotice);
      });
    }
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
            onPressed: openNoticeForm,
            icon: const Icon(Icons.add),
            tooltip: 'Add Notice',
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: notices.length,

        itemBuilder: (context, index) {
          final notice = notices[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            elevation: 3,

            child: ListTile(
              contentPadding: const EdgeInsets.all(15),

              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                child: Text('${notice.id}'),
              ),

              title: Text(
                notice.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  notice.body,
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
