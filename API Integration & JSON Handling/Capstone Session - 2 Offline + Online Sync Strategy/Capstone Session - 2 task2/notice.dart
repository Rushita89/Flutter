class Notice {
  final int id;
  final String title;
  final String body;
  final DateTime? savedAt;

  Notice({
    required this.id,
    required this.title,
    required this.body,
    this.savedAt,
  });

  factory Notice.fromJson(Map<String, dynamic> json) {
    return Notice(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
    };
  }
}
