import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/expense_controller.dart';
import 'add_expense_page.dart';

class HomePage extends StatelessWidget {
  final ExpenseController controller =
      Get.put(ExpenseController());

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gastos Personales"),
      ),
      body: Column(
        children: [
          Obx(() => Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  "Total: \$${controller.total.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
              )),
          Expanded(
            child: Obx(() => ListView.builder(
                  itemCount: controller.expenses.length,
                  itemBuilder: (context, index) {
                    final expense =
                        controller.expenses[index];
                    return ListTile(
                      title: Text(expense.title),
                      subtitle:
                          Text("\$${expense.amount}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () =>
                            controller.removeExpense(
                                expense),
                      ),
                    );
                  },
                )),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => AddExpensePage());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}