import 'teacher_1.dart';
class Coursera{
  List <Teacher> teachers=[];
  void registerTeacher(String name,String email,String password){
    Teacher newTeacher=Teacher(name: name, email: email, password: password);
    teachers.add(newTeacher);
  }
  String? loginTeacher(String name,String password){
    for(int i=0;i<teachers.length;i++){
      if(teachers[i].name==name&&teachers[i].password==password){
        return 'Teacher logged in successfully';
      }
    }
    return null;

  }
}

