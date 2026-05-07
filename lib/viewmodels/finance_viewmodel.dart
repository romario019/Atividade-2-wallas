import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class FinanceViewModel extends ChangeNotifier {
  final List<TransactionModel> _transactions = [
    TransactionModel(title: 'Salário Estágio', value: 1200.0, date: DateTime.now(), isIncome: true),
    TransactionModel(title: 'Mensalidade Unex', value: 850.0, date: DateTime.now(), isIncome: false),
    TransactionModel(title: 'Aluguel', value: 300.0, date: DateTime.now(), isIncome: false),
  ];

  List<TransactionModel> get transactions => _transactions;

  double get totalBalance => totalIncome - totalExpense;
  
  double get totalIncome => _transactions
      .where((t) => t.isIncome)
      .fold(0, (sum, item) => sum + item.value);

  double get totalExpense => _transactions
      .where((t) => !t.isIncome)
      .fold(0, (sum, item) => sum + item.value);

  void addTransaction(TransactionModel t) {
    _transactions.insert(0, t);
    notifyListeners();
  }
}