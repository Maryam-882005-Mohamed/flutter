import 'package:flutter/material.dart';
import 'package:untitled/screens/secondApp.dart';
import 'package:untitled/screens/thirdApp.dart';
import 'fourthApp.dart';
class firapp extends StatelessWidget {
  const firapp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(" Color Home  ",style: TextStyle(fontSize: 20,fontWeight:FontWeight.bold),),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            MaterialButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>SecondApp(name: "Red",)));
            },
                color: Colors.red,
                child: Text("Red"),
            ),
            MaterialButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>thirapp(color: "Green",)));
            },
              color: Colors.green,
              child: Text("Green"),
            )
            ,MaterialButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>fourthapp(color: "Blue",)));
            },
              color: Colors.blue,
              child: Text("Blue"),
            )
          ],
        ),
      ),
    );
  }
}