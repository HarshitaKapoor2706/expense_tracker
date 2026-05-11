import 'package:flutter/material.dart';
import 'package:expense_tracker/widgets/expenses.dart';
import 'package:flutter/services.dart';
var kcolorScheme = ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 0, 102, 0),) ;  

void main() {
  //WidgetsFlutterBinding.ensureInitialized();
  //SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp,
  //]).then((fn){



  runApp( MaterialApp(
    theme: ThemeData().copyWith(
      colorScheme: kcolorScheme,
      appBarTheme: const AppBarTheme().copyWith(
        backgroundColor: kcolorScheme.onPrimaryContainer,
        foregroundColor: kcolorScheme.primaryFixedDim,
      ),
      cardTheme: CardThemeData().copyWith(
        color: kcolorScheme.onSecondary,
       
        margin: EdgeInsets.symmetric( vertical: 8 , horizontal: 15)
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kcolorScheme.onPrimaryContainer,
        )
      ),
      textTheme: TextTheme().copyWith(
        titleLarge: TextStyle(
          fontWeight: FontWeight.normal,
          color: kcolorScheme.onSecondaryContainer,
          fontSize: 20,
            
          ),
          titleSmall: TextStyle(
            fontWeight: FontWeight.normal,
            color: kcolorScheme.onPrimaryContainer,
            fontSize: 10,

          )
        ),
       
      ),
    home: Expenses(),
  ));
    //});
}

