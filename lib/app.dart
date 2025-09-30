import 'package:calculatorapp/screens/splash_screen.dart';
import 'package:flutter/material.dart';

class CalculatorApp extends StatelessWidget{
  const CalculatorApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}