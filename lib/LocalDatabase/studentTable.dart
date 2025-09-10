import 'package:sqflite/sqflite.dart';

class StudentTable {
  late Database db;

  createTable() async {
    db = await openDatabase(
      "u.db",
      version: 1,
      onCreate: (d, i) async {
        await d.execute(
          "CREATE TABLE student (id INTEGER PRIMARY KEY, email TEXT, password TEXT, age INTEGER, grade TEXT, subject TEXT,gender TEXT)",
        );
        print("table student created");
      },
      onOpen: (n) {
        print("database opened");
      },
    );
  }

  insertUser({
    required String email,
    required String password,
    required int age,
    required String grade,
    required String subject,
    required String gender,
  }) async {
    await db.transaction((txt) async {
      await txt.rawInsert(
        "INSERT INTO student ( email, password, age, grade, subject,gender) VALUES (?, ?, ?, ?, ?, ?)",
        [ email, password, age, grade, subject,gender],
      ).then((i) {
        print("Inserted Row $i");
      }).catchError((e) {
        print("Error is $e");
      });
    });
  }

  updateStudent({required String newPassword, required int userid}) async {
    await db.rawUpdate(
      "UPDATE student SET password = ? WHERE id = ?",
      [newPassword, userid],
    ).then((i) {
      print("Updated Row $i");
    }).catchError((e) {
      print("Error is $e");
    });
  }

  deleteStudent({required int user_id}) async {
    await db.rawDelete(
      "DELETE FROM student WHERE id = ?",
      [user_id],
    ).then((i) {
      print("Deleted Row $i");
    }).catchError((e) {
      print("Error is $e");
    });
  }

  showStudents() async {
    await db.rawQuery("SELECT * FROM student").then((i) {
      print("Students are $i");
    }).catchError((e) {
      print("Error is $e");
    });
  }
}

