import 'package:flutter/material.dart';

class NoticeFormScreen extends StatefulWidget {
  const NoticeFormScreen({super.key});

  @override
  State<NoticeFormScreen> createState() =>
      _NoticeFormScreenState();
}

class _NoticeFormScreenState
    extends State<NoticeFormScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController titleController =
  TextEditingController();

  final TextEditingController messageController =
  TextEditingController();

  void postNotice() {
    if (_formKey.currentState!.validate()) {

      String title = titleController.text;
      String message = messageController.text;

      // Print values in Debug Console
      print('========== NEW NOTICE ==========');
      print('Title: $title');
      print('Message: $message');
      print('================================');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Notice posted successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      titleController.clear();
      messageController.clear();
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Society Notice Board'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Center(
                child: Icon(
                  Icons.campaign,
                  size: 70,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 15),

              const Center(
                child: Text(
                  'Green Valley Residency',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  'Post a new society notice',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Title Label
              const Text(
                'Notice Title',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // Title TextFormField
              TextFormField(
                controller: titleController,

                decoration: const InputDecoration(
                  hintText: 'Enter notice title',
                  prefixIcon: Icon(Icons.title),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter notice title';
                  }

                  if (value.trim().length < 5) {
                    return 'Title must be at least 5 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              // Message Label
              const Text(
                'Notice Message',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // Message TextFormField
              TextFormField(
                controller: messageController,

                maxLines: 3,

                decoration: const InputDecoration(
                  hintText: 'Enter notice message',
                  prefixIcon: Icon(Icons.message),
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter notice message';
                  }

                  if (value.trim().length < 10) {
                    return 'Message must be at least 10 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              // Post Notice Button
              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton.icon(
                  onPressed: postNotice,

                  icon: const Icon(Icons.send),

                  label: const Text(
                    'Post Notice',
                    style: TextStyle(fontSize: 16),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
