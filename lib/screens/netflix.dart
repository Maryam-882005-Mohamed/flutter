import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Text("Netflix",style:TextStyle(fontSize: 50,fontWeight: FontWeight.bold,color: Colors.red),),
          ),
          centerTitle: true,
          backgroundColor:Colors.black,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.local_movies_rounded), text: "Movies"),
              Tab(icon: Icon(Icons.person), text: "Profile"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text("🏠 Home Page", style: TextStyle(fontSize: 20))),
            Center(child: Text("💬 Chat Page", style: TextStyle(fontSize: 20))),
            Center(child: Text("👤 Profile Page", style: TextStyle(fontSize: 20))),
          ],
        ),
      ),
    );
  }
}
