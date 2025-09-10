import 'course_1.dart';

class Teacher{
  late String name ;
  late String email ;
  late String password ;
  List<Course> courses=[];
  Teacher({required this.name,required this.email,required this.password});
  void addNewCourse(Course course){
    courses.add(course);
  }
  void deleteCourse(String courseName){
    for(int i=0;i<courses.length;i++){
      if(courses[i].course_name==courseName){
        courses.removeAt(i);
        break;
      }
    }

  }
  
}