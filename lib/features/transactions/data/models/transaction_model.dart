import 'package:hesba/features/transactions/data/models/category_model.dart';

class TransactionModel {
  final String transactionId;
  final CategoryModel category;
  final String amount;
  final DateTime dateTime;
  final TransactionType type;
  final String? note;

  const TransactionModel({
    required this.transactionId,
    required this.category,
    required this.amount,
    required this.dateTime,
    required this.type,
    this.note,
  });
}

enum TransactionType { income, expense }
