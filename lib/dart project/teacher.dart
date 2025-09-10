import 'course.dart';

class Teacher {
  String name;
  String email;
  String password;
  List<Course> courses = [];
  Teacher({required this.name, required this.email, required this.password});
  void addNewCourse(Course course) {
    courses.add(course);
  }
  void deleteCourse(String courseName) {
    for (int i = 0; i < courses.length; i++) {
      if (courses[i].courseName == courseName) {
        courses.removeAt(i);
        break;
      }
    }
  }
}
