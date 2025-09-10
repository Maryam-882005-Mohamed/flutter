import 'package:flutter/material.dart';
class thirapp extends StatelessWidget{
  final String color;
  const thirapp({super.key,required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("The color is $color",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
        centerTitle: true,
        backgroundColor: Colors.greenAccent,
      ),
      body: Container(
        color: Colors.green,
      ),
    );
  }

}