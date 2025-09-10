import 'package:bloc/bloc.dart';
import 'package:sqflite/sqflite.dart';
import 'package:untitled/cubit/studentCubit/studentLogic.dart';

class StudentLogic extends Cubit<StudentState> {
  StudentLogic() : super(InitStudent());

  late Database db;
  late List<Map> students;
  late String result;

  Future<String> createTable() async {
    db = await openDatabase(
      "u.db",
      version: 1,
      onCreate: (d, i) async {
        await d.execute(
          "CREATE TABLE student (id INTEGER PRIMARY KEY, email TEXT, password TEXT, age INTEGER, grade TEXT, subject TEXT, gender TEXT)",
        );
        result = "table student created";
        emit(CreateStudent());
      },
      onOpen: (n) {
        print("database opened");
      },
    );
    return result;
  }

  Future<String> insertUser({
    required String email,
    required String password,
    required int age,
    required String grade,
    required String subject,
    required String gender,
  }) async {
    await db.transaction((txt) async {
      await txt.rawInsert(
        "INSERT INTO student (email, password, age, grade, subject, gender) VALUES (?, ?, ?, ?, ?, ?)",
        [email, password, age, grade, subject, gender],
      ).then((i) {
          result = "Inserted Row $i";
          emit(InsertStudent());
      }).catchError((e) {
        result = "Error is $e";
        emit(InsertStudent());
      });
    });
    return result;
  }

  Future<String> updateStudent({required String newPassword, required int userid}) async {
    await db.rawUpdate(
      "UPDATE student SET password = ? WHERE id = ?",
      [newPassword, userid],
    ).then((i) {
      if (i != 0) {
        result = "Updated Row $i";
        emit(UpdateStudent());
      } else {
        result = "No rows updated";
        emit(UpdateStudent());
      }
    }).catchError((e) {
      result = "Error is $e";
      emit(UpdateStudent());
    });
    return result;
  }

  Future<String> deleteStudent({required int user_id}) async {
    await db.rawDelete(
      "DELETE FROM student WHERE id = ?",
      [user_id],
    ).then((i) {
      if (i != 0) {
        result = "Deleted Row $i";
        emit(DeleteStudent());
      } else {
        result = "No rows deleted";
        emit(DeleteStudent());
      }
    }).catchError((e) {
      result = "Error is $e";
      emit(DeleteStudent());
    });
    return result;
  }

  Future<List<Map>> showStudent() async {
    List<Map> students = [];
    await db.rawQuery("SELECT * FROM student").then((output) {
      students = output;
      emit(ShowStudent());
    }).catchError((e) {
      print("Error is $e");
      emit(ShowStudent());
    });
    return students;
  }
}
