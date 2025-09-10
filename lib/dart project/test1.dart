import 'dart:io';


import 'employee.dart';

main() {
  List<Employee> emps = [];
  print(" please enter number of employees: ");
  int numEmps = int.parse(stdin.readLineSync()!);
  for (int i = 0; i < numEmps; i++) {
    print(" please enter employee code of ${i + 1} employee: ");
    int code = int.parse(stdin.readLineSync()!);
    print(" please enter name: ");
    String name = stdin.readLineSync()!;
    print(" please enter Salary: ");
    double salary = double.parse(stdin.readLineSync()!);
    print(" please enter number of departments: ");
    int depCount = int.parse(stdin.readLineSync()!);
    List<String> departs = [];
    for (int j = 0; j < depCount; j++) {
      print(" please enter Department ${j + 1}: ");
      departs.add(stdin.readLineSync()!);
    }
    emps.add(Employee(code, name, salary, departs));
  }
  emps.forEach((element) {
    element.printData();
  });
  Employee maxEmp = emps[0];
  Employee minEmp = emps[0];
  double totalSalary = 0;
  emps.forEach((element) {
    totalSalary += element.salary;
    if (element.salary > maxEmp.salary) {
      maxEmp = element;
    }
    if (element.salary < minEmp.salary) {
      minEmp = element;
    }
  });
  double avgSalary = totalSalary / emps.length;
  print("employee with max salary: ${maxEmp.name} : ${maxEmp.salary}");
  print("employee with min salary:: ${minEmp.name} : ${minEmp.salary}");
  print("total of salaries: $totalSalary");
  print("average salary: $avgSalary");
}
