import 'lecture_1.dart';
import 'sheet_1.dart';

class Course{
  List<Lecture> lectures=[];
  List<Sheet> sheets=[];
  late String course_name;
  late String description;
  Course({required this.course_name,required this.description});
  void addNewLecture(Lecture lecture){
    lectures.add(lecture);
  }
  void deleteLecture(String lectureName){
    for(int i=0;i<lectures.length;i++){
      if(lectures[i].lecture_name==lectureName){
        lectures.removeAt(i);
        break;
      }
    }
  }
  void addNewSheet(Sheet sheet){
    sheets.add(sheet);
  }
  void deleteSheet(String sheetNumber) {
    for (int i = 0; i < sheets.length; i++) {
      if (sheets[i].sheet_number == sheetNumber) {
        sheets.removeAt(i);
        break;
      }
    }
  }
}