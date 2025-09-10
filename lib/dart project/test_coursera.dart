
import 'lecture_1.dart';
import 'sheet_1.dart';
import 'course_1.dart';
import 'coursera_web.dart';
import 'teacher_1.dart';
void main() {
  Coursera site = Coursera();
  site.registerTeacher("Ali", "ali@mail.com", "1234");
  Teacher? teacher = site.loginTeacher("Ali", "1234") as Teacher?;
  if (teacher != null) {
    Course course1 = Course(course_name: "Flutter Basics", description: "Introduction to Flutter");
    teacher.addNewCourse(course1);
    course1.addNewLecture(Lecture(lecture_name: "Intro to Flutter", description: "Introduction to Flutter", filename: "intro.pdf"));
    course1.addNewLecture(Lecture(lecture_name: "Flutter Basics", description: "Basics of Flutter", filename: "basics.pdf"));
    course1.addNewSheet(Sheet(sheet_number: "1", description: "Practice basics", filename: "sheet1.pdf"));
    course1.addNewSheet(Sheet(sheet_number: "2", description: "Practice advanced", filename: "sheet2.pdf"));
    course1.deleteLecture("Intro to Flutter");
    course1.deleteSheet("sheet1.pdf");
    teacher.deleteCourse("Flutter Basics");
  }
}

