import 'package:flutter/material.dart';
import 'package:untitled/screens/studentLogin.dart';
import 'package:untitled/screens/studentScreens/studentHome.dart';
import 'package:sqflite/sqflite.dart';
import 'cubit/studentCubit/studentState.dart';
import 'dart project/counterapp.dart';





import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/cubit/studentCubit/studentLogic.dart'; // Adjust path as needed
// Import your StudentManagementScreen file

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Management App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: BlocProvider(
        create: (context) => StudentLogic(),
        child: StudentManagementScreen(),
      ),
    );
  }
}