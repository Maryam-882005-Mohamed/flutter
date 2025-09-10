import 'package:untitled/dart%20project/sheet.dart';

import 'lecture.dart';
class Course {
  String courseName;
  String description;
  List<Lecture> lectures = [];
  List<Sheet> sheets = [];
  Course({required this.courseName, required this.description});
  void addNewLecture(Lecture lecture) {
    lectures.add(lecture);
  }
  void deleteLecture(String lectureName) {
    for (int i = 0; i < lectures.length; i++) {
      if (lectures[i].lectureName == lectureName) {
        lectures.removeAt(i);
        break;
      }
    }
  }
  void addNewSheet(Sheet sheet) {
    sheets.add(sheet);
  }
  void deleteSheet(String sheetNumber) {
    for (int i = 0; i < sheets.length; i++) {
      if (sheets[i].sheetNumber == sheetNumber) {
        sheets.removeAt(i);
        break;
      }
    }
  }
}