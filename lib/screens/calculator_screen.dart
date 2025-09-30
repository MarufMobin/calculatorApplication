import 'dart:ui';

import 'package:calculatorapp/widgets/calculator_functionality.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF109DFF),

      body: Stack(
        children: [
          Center(

            // The Body Design are here
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaY: 30, sigmaX: 30),
                child: Container(
                  width: double.maxFinite,
                  height: double.maxFinite,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0XFFFFFFFF),
                        Colors.white.withOpacity(0.5),
                      ],
                      begin: Alignment.topLeft,
                    ),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 2.5,
                    ),
                  ),

                  // The Calculator Body Are Start here

                  child: CalculatorFunctionality(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
