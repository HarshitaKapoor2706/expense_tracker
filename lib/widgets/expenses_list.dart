import 'package:expense_tracker/Model/expense.dart';
import 'package:expense_tracker/widgets/expenses_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({ super.key ,
   required this.expenses,
   required this.OnremoveExpense,});
  final List<Expense> expenses;

final void Function(Expense expense) OnremoveExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount:expenses.length,
      itemBuilder: (ctx,index) =>Dismissible
      (key: ValueKey(ExpensesItem(expenses[index])),
      background: Container(
        color: Theme.of(context).colorScheme.error,
        margin: EdgeInsets.symmetric(horizontal: 
        Theme.of(context).cardTheme.margin!.horizontal,
      ))
      ,onDismissed: (direction) {OnremoveExpense(expenses[index]);},
       child: ExpensesItem(expenses[index])) ,
      );

    
  }

}