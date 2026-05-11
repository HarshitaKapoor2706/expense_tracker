import 'package:expense_tracker/Model/expense.dart';
import 'package:flutter/material.dart';

class ExpensesItem extends StatelessWidget{

const ExpensesItem(this.expense , {super.key});

final Expense expense;
@override
  Widget build(BuildContext context) {
    return  Card(child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      
        
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              expense.title, 
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,),
            const SizedBox(height: 4,),
            Row(
             
              children: [
                
             
                Text('₹'
                  '${expense.amount.toStringAsFixed(2)}',
                style:Theme.of(context).textTheme.titleSmall
                 ),
                 const SizedBox(width: 15,),
            Icon(CategoryIcon[expense.category]),
                    
                    const Spacer(),
                    Text(
                      expense.formattedDate , 
                      style:Theme.of(context).textTheme.titleSmall),
                  ],
                )
              ],
            )
          ,
        )
      );
    
  }
}