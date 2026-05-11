
import 'package:expense_tracker/chart/chart.dart';
import 'package:expense_tracker/Model/expense.dart';

import 'package:expense_tracker/widgets/expenses_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';

import 'package:flutter/material.dart';

class Expenses extends StatefulWidget{

  const Expenses ({super.key});
@override
  State<Expenses> createState() {
    return _ExpensesState();
  }
  }
  


class _ExpensesState extends State<Expenses>{
  final List<Expense> _registeredexpense = [ 
    Expense
    (title: 'flutter course',
     amount: 12.3, 
     date: DateTime.now(),
      category: Category.work,
      ),
      Expense
    (title: 'cinema',
     amount: 12.99, 
     date: DateTime.now(),
      category: Category.leisure,
      ),
     
  ];
  void _expensesAddButton(){
     
     showModalBottomSheet(
      isScrollControlled: true,
       useSafeArea: true, // stay away from mobile features like camera on top
       
      context: context, 
    builder: (ctx) =>
     NewExpense(OnAddexpense: _addexpense )
     );
  }


void _addexpense(Expense expense ){
  setState(() {
    _registeredexpense.add(expense);
  });

}
void OnremoveExpense(Expense expense){
  final expenseIndex = _registeredexpense.indexOf(expense);
  setState(() {
    _registeredexpense.remove(expense);
  });
     //we need to accept this function in expenses_list now
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Text('Expense Deleted'),
      action: SnackBarAction(
        label: 'Undo',
         onPressed: (){
          _registeredexpense.insert(expenseIndex, expense);
         }),)
    

  );

}



 @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    print(MediaQuery.of(context).size.height);
    Widget mainContent = const Center(
      child: Text('No expenses found. Start adding some!'),
    );

if(_registeredexpense.isNotEmpty){
  mainContent= ExpensesList(
    expenses: _registeredexpense ,
   OnremoveExpense: OnremoveExpense);
}



  return Scaffold(
    appBar: AppBar(
      title: Text('ExpenseTracker'),
      actions: [
        IconButton(
  onPressed: (){  _expensesAddButton();} , icon:Icon( Icons.add))
      ],
    ),
    
    body: width < 600 
    ? Column(
    children: [
      Chart(expenses: _registeredexpense),
     Expanded(
      child:mainContent,
),
],
)
: Row(
  children: [
    Expanded(child: 
     Chart(expenses: _registeredexpense),
    ),
     Expanded(
      child:mainContent,
          
  )
]

)
);
  
  }
  }




