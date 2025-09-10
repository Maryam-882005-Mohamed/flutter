import 'dart:io';

void main() {
  List<Map<String, dynamic>> students = [];
  String char;
  do {
    print("please enter number of students :");
    int num = int.parse(stdin.readLineSync()!);
    for (int i = 1; i <= num; i++) {
      List<int> degrees = [];
      print("please enter information of student $i");
      print("please enter Id");
      int id = int.parse(stdin.readLineSync()!);
      print("please enter name");
      String name = stdin.readLineSync()!;
      int degCount;
      while (true) {
        print("Please enter number of degrees :");
        degCount = int.parse(stdin.readLineSync()!);
        if (degCount >= 3) break;
        print("Please enter number of degrees more than 3");
      }
      for (int i = 0; i < degCount; i++) {
        int deg;
        while (true) {
          print("Please enter the degrees :");
          deg = int.parse(stdin.readLineSync()!);
          if (deg <= 50) break;
          print("Please enter the degrees less than or equal 50");
        }
        degrees.add(deg);
      }
      int totalDegree = 0;
      for (int i = 0; i < degrees.length; i++) {
        totalDegree += degrees[i];
      }
      dynamic percent = (totalDegree / (degCount * 50)) * 100;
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
      students.add({
        "Id": id,
        "Name": name,
        "Degrees": degrees,
        "Total": totalDegree,
        "Percent": percent,
        "Grade": grade,
      });
    }
    print("   Students certificate  ");
    for (int i = 0; i < students.length; i++) {
      print("Name: ${students[i]["Name"]}");
      print("ID: ${students[i]["Id"]}");
      print("Degrees: ${students[i]["Degrees"]}");
      print("Total: ${students[i]["Total"]}");
      print("Percent: ${students[i]["Percent"]}%");
      print("Grade: ${students[i]["Grade"]}");

    }
    Map<String, dynamic> highest = students[0];
    Map<String, dynamic> lowest = students[0];
    for (int i = 1; i < students.length; i++) {
      if (students[i]['Percent'] > highest['Percent']) {
        highest = students[i];
      }
      if (students[i]['Percent'] < lowest['Percent']) {
        lowest = students[i];
      }
    }
    print("Highest: ${highest["Name"]}");
    print("Lowest: ${lowest["Name"]}");
    print("Do you want to add another student ? (yes/no): ");
    char = stdin.readLineSync()!.toLowerCase();
  } while (char == "yes");


}