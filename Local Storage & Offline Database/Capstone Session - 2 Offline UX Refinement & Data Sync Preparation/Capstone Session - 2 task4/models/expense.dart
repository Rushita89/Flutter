class Expense {
  final int? id;
  final String title;
  final double amount;
  final String category;
  final String date;
  final String note;

  final int synced;
  final String? updatedAt;

  Expense({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.note,
    this.synced = 0,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category,
      'date': date,
      'note': note,
      'synced': synced,
      'updated_at': updatedAt,
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'] as int?,
      title: map['title'] as String,
      amount: (map['amount'] as num).toDouble(),
      category: map['category'] as String,
      date: map['date'] as String,
      note: map['note'] as String? ?? '',
      synced: (map['synced'] as int?) ?? 0,
      updatedAt: map['updated_at'] as String?,
    );
  }
}
