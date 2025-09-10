import 'package:flutter/material.dart';

void main() {
  runApp(FirstApp());
}

class FirstApp extends StatefulWidget {
  @override
  _FirstAppState createState() => _FirstAppState();
}

class _FirstAppState extends State<FirstApp> {
  String display = ""; // what will be shown on screen
  String firstNum = "";
  String secondNum = "";
  String operator = "";
  bool calculated = false;

  void buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        display = "";
        firstNum = "";
        secondNum = "";
        operator = "";
        calculated = false;
      } else if (value == "+" || value == "-" || value == "*" || value == "/") {
        if (!calculated) {
          firstNum = display;
          operator = value;
          display += value; // show operator in equation
        }
      } else if (value == "=") {
        if (operator.isNotEmpty) {
          secondNum = display.split(operator)[1]; // get second number
          double num1 = double.parse(firstNum);
          double num2 = double.parse(secondNum);
          double result = 0;
          if (operator == "+") result = num1 + num2;
          if (operator == "-") result = num1 - num2;
          if (operator == "*") result = num1 * num2;
          if (operator == "/") result = num1 / num2;

          display += "=" + result.toString(); // show full equation
          calculated = true;
        }
      } else {
        if (calculated) {
          display = ""; // start new equation after previous calculation
          calculated = false;
        }
        display += value; // add number to display
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Calculator App"),
          backgroundColor: Colors.blue,
        ),
        body: Container(
          padding: EdgeInsets.all(10),
          color: Colors.cyanAccent,
          child: Column(
            children: [
              Container(
                alignment: Alignment.centerRight,
                padding: EdgeInsets.all(20),
                child: Text(
                  display,
                  style: TextStyle(fontSize: 40),
                ),
              ),
              SizedBox(height: 10),

              // Row 1
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("1"), child: Text("1", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("2"), child: Text("2", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("3"), child: Text("3", style: TextStyle(fontSize: 20))),
                ],
              ),

              SizedBox(height: 10),
              // Row 2
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("4"), child: Text("4", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("5"), child: Text("5", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("6"), child: Text("6", style: TextStyle(fontSize: 20))),
                ],
              ),

              SizedBox(height: 10),
              // Row 3
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("7"), child: Text("7", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("8"), child: Text("8", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("9"), child: Text("9", style: TextStyle(fontSize: 20))),
                ],
              ),

              SizedBox(height: 10),
              // Row 4
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("0"), child: Text("0", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("+"), child: Text("+", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("-"), child: Text("-", style: TextStyle(fontSize: 20))),
                ],
              ),

              SizedBox(height: 10),
              // Row 5
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("*"), child: Text("*", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("/"), child: Text("/", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("C"), child: Text("C", style: TextStyle(fontSize: 20))),
                  MaterialButton(color: Colors.grey, minWidth: 70, height: 70, onPressed: () => buttonPressed("="), child: Text("=", style: TextStyle(fontSize: 20))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

