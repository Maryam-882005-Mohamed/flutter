class Employee {
  late int empcode;
  late String name;
  late double salary;
  List<String> departs=[];
  Employee(int empcode, String name, double salary, List<String> departs) {
    this.empcode = empcode;
    this.name = name;
    this.salary = salary;
    this.departs = departs;
  }
  void printData() {
    print(" ------- Employee information -------");
    print("EmpCode: $empcode");
    print("Name: $name");
    print("Salary: $salary");
    print("Departments: ${departs.join(', ')}");
    print("-----------------------");
  }
}
