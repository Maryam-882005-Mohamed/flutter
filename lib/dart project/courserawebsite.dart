import 'package:untitled/dart%20project/teacher.dart';

class CourseraWebsite {
  List<Teacher> teachers = [];

  void registerTeacher(String name, String email, String password) {
    Teacher newTeacher = Teacher(name: name, email: email, password: password);
    teachers.add(newTeacher);
  }

  Teacher? loginTeacher(String name, String password) {
    for (int i = 0; i < teachers.length; i++) {
      if (teachers[i].name == name && teachers[i].password == password) {
        return teachers[i];
      }
    }
    return null;
  }
}
