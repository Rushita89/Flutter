import 'dart:convert';

import 'package:flutter/material.dart';

import 'notice_api.dart';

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

  bool isLoading = false;

  Future<void> submitNotice() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final title = titleController.text.trim();
    final message = messageController.text.trim();

    setState(() {
      isLoading = true;
    });

    try {
      // Call POST API
      final response = await postNotice(title, message);

      if (!mounted) return;

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);

        final int id = data['id'];

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Notice posted (ref #$id)'),
            backgroundColor: Colors.green,
          ),
        );

        titleController.clear();
        messageController.clear();

        print('Notice posted successfully!');
        print('Reference ID: $id');
        print('Title: $title');
        print('Message: $message');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to post notice. Status code: ${response.statusCode}',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error posting notice: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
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

              const SizedBox(height: 30),

              const Text(
                'Notice Title',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: titleController,

                decoration: const InputDecoration(
                  hintText: 'Enter notice title',
                  prefixIcon: Icon(Icons.title),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Please enter notice title';
                  }

                  if (value.trim().length < 5) {
                    return 'Title must be at least 5 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              const Text(
                'Notice Message',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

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
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Please enter notice message';
                  }

                  if (value.trim().length < 10) {
                    return 'Message must be at least 10 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton.icon(
                  onPressed: isLoading
                      ? null
                      : submitNotice,

                  icon: isLoading
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                      : const Icon(Icons.send),

                  label: Text(
                    isLoading
                        ? 'Posting Notice...'
                        : 'Post Notice',
                    style: const TextStyle(fontSize: 16),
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
