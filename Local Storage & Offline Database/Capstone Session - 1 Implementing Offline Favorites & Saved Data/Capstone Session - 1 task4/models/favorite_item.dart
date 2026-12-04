class FavoriteItem {
  final int? id;
  final int expenseId;
  final String title;
  final double amount;
  final String category;
  final String savedOn;

  FavoriteItem({
    this.id,
    required this.expenseId,
    required this.title,
    required this.amount,
    required this.category,
    required this.savedOn,
  });

  // Convert object into Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'expense_id': expenseId,
      'title': title,
      'amount': amount,
      'category': category,
      'saved_on': savedOn,
    };
  }

  // Convert Map into object
  factory FavoriteItem.fromMap(Map<String, dynamic> map) {
    return FavoriteItem(
      id: map['id'] as int?,
      expenseId: map['expense_id'] as int,
      title: map['title'] as String,
      amount: (map['amount'] as num).toDouble(),
      category: map['category'] as String,
      savedOn: map['saved_on'] as String,
    );
  }
}
