class Employee{
  late int empcode;
  late String name;
  late double salary;
  List<String> departs=[];
  Employee({required this.empcode,required this.name,required this.salary,required this.departs});
  void printData() {
    print(" ------- Employee information -------");
    print("EmpCode: $empcode");
    print("Name: $name");
    print("Salary: $salary");
    print("Departments: ${departs.join(', ')}");
    print("-----------------------");
  }
}