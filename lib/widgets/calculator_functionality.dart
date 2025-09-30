import 'package:flutter/material.dart';

class CalculatorFunctionality extends StatefulWidget {
  const CalculatorFunctionality({super.key});
  @override
  State<CalculatorFunctionality> createState() =>
      _CalculatorFunctionalityState();
}

class _CalculatorFunctionalityState extends State<CalculatorFunctionality> {
  String _outPut = '0';
  String _inPut = '0';
  String _opt = '0';
  double num1 = 0;
  double num2 = 0;
  void buttonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _outPut = '0';
        _inPut = '0';
        _opt = '0';
        num1 = 0;
        num2 = 0;
      } else if (value == '=') {
        num2 = double.parse(_inPut);
        if (_opt == '+') {
          _outPut = (num1 + num2).toString();
        } else if (_opt == '-') {
          _outPut = (num1 - num2).toString();
        } else if (_opt == 'X') {
          _outPut = (num1 * num2).toString();
        } else if (_opt == '÷') {
          _outPut = (num2 != 0) ? (num1 / num2).toString() : 'Error Syntex';
        }
        _inPut = _outPut;
      } else if (['+', '-', 'X', '÷'].contains(value)) {
        num1 = double.parse(_inPut);
        _opt = value;
        _inPut = '';
      } else {
        if (_inPut == '0') {
          _inPut = value;
        } else {
          _inPut += value;
        }
        _outPut = _inPut;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF000000),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0XFFFFFFFF), Color(0XFFBBE5F0)],
            begin: Alignment.topLeft,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  _outPut,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Row(
              children: [
                BuildButton(onClick: () => buttonPressed('7'), title: '7'),
                BuildButton(onClick: () => buttonPressed('8'), title: '8'),
                BuildButton(onClick: () => buttonPressed('9'), title: '9'),
                BuildButton(
                  onClick: () => buttonPressed('÷'),
                  title: '÷',
                  fColor: Colors.orange,
                  color: Color(0XFFEBE8E8),
                ),
              ],
            ),
            Row(
              children: [
                BuildButton(onClick: () => buttonPressed('4'), title: '4'),
                BuildButton(onClick: () => buttonPressed('5'), title: '5'),
                BuildButton(onClick: () => buttonPressed('6'), title: '6'),
                BuildButton(
                  onClick: () => buttonPressed('X'),
                  title: 'X',
                  color: Color(0XFFEBE8E8),
                  fColor: Colors.orange,
                ),
              ],
            ),
            Row(
              children: [
                BuildButton(onClick: () => buttonPressed('1'), title: '1'),
                BuildButton(onClick: () => buttonPressed('2'), title: '2'),
                BuildButton(onClick: () => buttonPressed('3'), title: '3'),
                BuildButton(
                  onClick: () => buttonPressed('-'),
                  title: '-',
                  color: Color(0XFFEBE8E8),
                  fColor: Colors.orange,
                ),
              ],
            ),
            Row(
              children: [
                BuildButton(
                  onClick: () => buttonPressed('C'),
                  title: 'C',
                  color: Color(0XFFEBE8E8),
                  fColor: Colors.red,
                ),
                BuildButton(onClick: () => buttonPressed('0'), title: '0'),
                BuildButton(
                  onClick: () => buttonPressed('='),
                  fColor: Colors.green,
                  title: '=',
                  color: Color(0XFFEBE8E8),
                ),
                BuildButton(
                  onClick: () => buttonPressed('+'),
                  title: '+',
                  color: Color(0XFFEBE8E8),
                  fColor: Colors.orange,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BuildButton extends StatelessWidget {
  final String title;
  Color? color;
  Color? fColor;
  final VoidCallback onClick;

  BuildButton({
    super.key,
    this.color,
    required this.title,
    required this.onClick,
    this.fColor,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ElevatedButton(
        onPressed: onClick,
        child: Text(title, style: TextStyle(fontSize: 24)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? Colors.transparent,
          foregroundColor: fColor ?? Colors.white,
          padding: EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
          ),
        ),
      ),
    );
  }
}
