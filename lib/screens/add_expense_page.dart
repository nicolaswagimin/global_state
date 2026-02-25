import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/expense_controller.dart';

class AddExpensePage extends StatelessWidget {
  final ExpenseController controller = Get.find();

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  AddExpensePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agregar Gasto")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration:
                  const InputDecoration(labelText: "Descripción"),
            ),
            TextField(
              controller: amountController,
              keyboardType:
                  const TextInputType.numberWithOptions(
                      decimal: true),
              decoration:
                  const InputDecoration(labelText: "Monto"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.addExpense(
                  titleController.text,
                  double.parse(amountController.text),
                );
                Get.back();
              },
              child: const Text("Guardar"),
            )
          ],
        ),
      ),
    );
  }
}