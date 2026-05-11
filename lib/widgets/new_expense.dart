

import 'package:expense_tracker/main.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/Model/expense.dart';
import 'package:intl/intl.dart';
final formatter = DateFormat.yMd(); 
class NewExpense extends StatefulWidget{
// ignore: non_constant_identifier_names
 const NewExpense({super.key , required this.OnAddexpense});

// ignore: non_constant_identifier_names
final void Function(Expense expense) OnAddexpense;
@override
  State<StatefulWidget> createState() {
return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense>{
  
 final _titleController = TextEditingController();
 final _amountController = TextEditingController();
 DateTime? selecteddate;
 Category _selectedCategory = Category.leisure;

 @override
  void dispose() {
   _titleController.dispose();
   _amountController.dispose();
    super.dispose();
  }

void  _presentdatepicker() async{
  final now = DateTime.now();
  final firstDate = DateTime(now.year-1,now.month,now.day);
 final presentdate =  await showDatePicker(context: context,
  initialDate: now,
   firstDate: firstDate, 
   lastDate: now,);
    setState(() {        // ✅ ADD setState so UI updates
    selecteddate = presentdate;});}

   void _submitExpenseData(){
 final enteredamount = double.tryParse(_amountController.text); // converts the string number for ex . '3.44'->3.44 returns null value if 'harshita'-> returns null
 final invalidamount = (enteredamount ==null || enteredamount<=0);
 if(_titleController.text.trim().isEmpty || invalidamount || selecteddate == null){
  showDialog(context: context, builder: (ctx) =>AlertDialog(
    title: Text('Invalid Input'),
    content: const Text('Please make sure valid entries were entered'),
    actions: [
      TextButton(onPressed: (){Navigator.pop(ctx);}, child: Text('Close'))
    ],
    ),

  ); // build takes context as input and reurns widget as value
return;
 }


   widget.OnAddexpense(Expense(title: _titleController.text,
    amount: enteredamount, date: selecteddate!, category: _selectedCategory));

Navigator.pop(context);
}


@override
  Widget build(BuildContext context) {
   final keyboardspace =  MediaQuery.of(context).viewInsets.bottom;
return LayoutBuilder(builder: (ctx,constraints){
  final width = constraints.maxWidth;



    return Padding(padding: EdgeInsets.fromLTRB(
    16,
    30,  
    16,
    keyboardspace + 35),
     child: SingleChildScrollView(
    child: Column(
      children: [
      if (width >= 600)
      Row( 
        
         children: [
          Expanded(
        child : TextField(
style: TextStyle( color: kcolorScheme.onPrimaryContainer),
         controller: _titleController,
          maxLength: 50,
          decoration: InputDecoration(
            label: Text('Title')
          ),
        ),
          ),
        const SizedBox(width :16 ),
         
          
            Expanded(
        child : TextField(
          style: TextStyle( color: kcolorScheme.onPrimaryContainer),
         controller: _amountController,
        keyboardType: TextInputType.number,
         decoration: InputDecoration(
            prefixText: '₹',
            label: Text('Amount')
          ),
        ),
    )
          ]
      )
          
    else
        TextField(
style: TextStyle( color: kcolorScheme.onPrimaryContainer),
         controller: _titleController,
          maxLength: 50,
          decoration: InputDecoration(
            label: Text('Title')
          ),
        ),
        if(width >= 600)
        Row(children: [
           DropdownButton(
              style: TextStyle( color: kcolorScheme.onPrimaryContainer),
            value: _selectedCategory,
            items: Category.values.map((Category) => DropdownMenuItem(value: Category,
            child: Text(Category.name.toUpperCase()
            ),
            ),
            )
            .toList(),
            onChanged: (value){

             if(value==null){
              return;
             } 
              setState(() {
                _selectedCategory=value;
              });
             }),
             const SizedBox(width: 24,),
             Expanded(
  child: Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
     Text(selecteddate == null ? 'No date selected'  : formatter.format(selecteddate!),   style: TextStyle( color: kcolorScheme.onPrimaryContainer   ),), // selecteddate is not null by putting !. we tell dart its not null.
    IconButton(onPressed: _presentdatepicker,
     icon: const Icon(Icons.calendar_month
     ),
     )
  ],))
           ],)
           else
        Row(
          children: [
            Expanded(
        child : TextField(
          style: TextStyle( color: kcolorScheme.onPrimaryContainer),
         controller: _amountController,
        keyboardType: TextInputType.number,
         decoration: InputDecoration(
            prefixText: '₹',
            label: Text('Amount')
          ),
        ),
            ),
const SizedBox(width:16),
Expanded(
  child: Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
     Text(selecteddate == null ? 'No date selected'  : formatter.format(selecteddate!),   style: TextStyle( color: kcolorScheme.onPrimaryContainer   ),), // selecteddate is not null by putting !. we tell dart its not null.
    IconButton(onPressed: _presentdatepicker,
     icon: const Icon(Icons.calendar_month
     ),
     )
  ],))
          ]
        ),
      
      const SizedBox(height: 16,), 
if ( width >= 600)
Row(children: [
  const Spacer(),
 TextButton(onPressed: 
            (){Navigator.pop(context);}, child: Text('Cancel',       style: TextStyle( color: kcolorScheme.onPrimaryContainer   ),)
            ),
            
            ElevatedButton(onPressed:
           (){  _submitExpenseData();},
           child: Text('Save Expense',  style: TextStyle( color: kcolorScheme.primaryFixedDim  ),
           )
           )
           ],)

   
         else ...[
        Row(
          children: [
            DropdownButton(
              style: TextStyle( color: kcolorScheme.onPrimaryContainer),
            value: _selectedCategory,
            items: Category.values.map((Category) => DropdownMenuItem(value: Category,
            child: Text(Category.name.toUpperCase()
            ),
            ),
            )
            .toList(),
            onChanged: (value){

             if(value==null){
              return;
             } 
              setState(() {
                _selectedCategory=value;
              });
             }),
            
            const  Spacer(),

            TextButton(onPressed: 
            (){Navigator.pop(context);}, child: Text('Cancel',       style: TextStyle( color: kcolorScheme.onPrimaryContainer   ),)
            ),
            
            ElevatedButton(onPressed:
           (){  _submitExpenseData();},
           child: Text('Save Expense',  style: TextStyle( color: kcolorScheme.primaryFixedDim  ),))
           ],),
        ]
      ]
    ),
    )
     );
    
  });
  }}
