import 'package:get/get.dart';
import '../models/expense.dart';

class ExpenseController extends GetxController {
  var expenses = <Expense>[].obs;

  void addExpense(String title, double amount) {
    expenses.add(Expense(title: title, amount: amount));
  }

  void removeExpense(Expense expense) {
    expenses.remove(expense);
  }

  double get total =>
      expenses.fold(0, (sum, item) => sum + item.amount);
}