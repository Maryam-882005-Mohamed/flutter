import 'package:flutter/material.dart';
class SecondApp extends StatelessWidget{
  final String name;
  const SecondApp({super.key,required this.name});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text("The color is $name",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
       centerTitle: true,
       backgroundColor: Colors.redAccent,
     ),
     body: Container(
       color: Colors.red,
       ),
   );
  }

}