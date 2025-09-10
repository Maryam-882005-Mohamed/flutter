import 'dart:io';
main() {
  List<Map<String, dynamic>> students = [];
  String ch;
  do{
    List<int> degrees=[];
    print("please enter number of students");
    int n=int.parse(stdin.readLineSync()!);
    for(int i=0;i<n;i++){
      print("please enter id of ${i+1} student ");
      int id=int.parse(stdin.readLineSync()!);
      print("please enter name of ${i+1} student ");
      String name=stdin.readLineSync()!;
      print("please enter number of degrees ");
      int m=int.parse(stdin.readLineSync()!);
      for(int j=0;j<m;j++){
        print("please enter degree ${j+1} ");
        int degree=int.parse(stdin.readLineSync()!);
        degrees.add(degree);
      }
      int totalDegree = 0;
      for (int i = 0; i < degrees.length; i++) {
        totalDegree += degrees[i];
      }
      dynamic percent = (totalDegree / ( m * 50)) * 100;
      String grade = "";
      if (percent >= 50 && percent <= 65) {
        grade = "pass";
      } else if (percent >= 66 && percent <= 75) {
        grade = "good";
      } else if (percent >= 76 && percent <= 85) {
        grade = "very Good";
      } else if (percent >= 86 && percent <= 100) {
        grade = "excellent";
      } else {
        grade = "Fail";
      }
      students.add(
          {
            "id":id,
            "name":name,
            "degrees":degrees,
            "total":totalDegree,
            "percent":percent,
            "grade":grade
          }
      );

    }
    print("   Students certificate  ");
    for (int i = 0; i < students.length; i++){
      print("Name: ${students[i]["name"]}");
      print("ID: ${students[i]["id"]}");
      print("Degrees: ${students[i]["degrees"]}");
      print("Total: ${students[i]["total"]}");
      print("Percent: ${students[i]["percent"]}%");
      print("Grade: ${students[i]["grade"]}");
    }
    Map<String, dynamic> highest = students[0];
    Map<String, dynamic> lowest = students[0];
    for (int i = 1; i < students.length; i++) {
      if (students[i]['percent'] > highest['percent']) {
        highest = students[i];
      }
      if (students[i]['percent'] < lowest['percent']) {
        lowest = students[i];
      }
    }
    print("Highest: ${highest["name"]}");
    print("Lowest: ${lowest["name"]}");
    print("Do you want to add a new student? (y/n)");
    ch=stdin.readLineSync()!;
  }while(ch=='y');
  print("");
  }