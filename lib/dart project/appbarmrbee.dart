import 'package:flutter/material.dart';

void main() {
  runApp(FirstApp());
}

class FirstApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.yellowAccent,
          title: Text(" Mr Bee "),
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "🐝",
              style: TextStyle(fontSize: 28),
            ),
          ),
          centerTitle: true,
          actions: [
            Icon(Icons.logout_rounded),
            SizedBox(width: 20),
            Icon(Icons.face),
          ],
        ),
        body: Center(
          child: Text(
            "Hello in B4Book App ",
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
