import 'package:sqflite/sqflite.dart';

class StudentTable {
  late Database db;

  createTable() async {
    db = await openDatabase(
      "u.db",
      version: 2, // زودنا الـ version عشان يقرأ onUpgrade
      onCreate: (d, i) async {
        await d.execute(
          "CREATE TABLE student (id INTEGER PRIMARY KEY, name TEXT, email TEXT, password TEXT, age INTEGER, grade TEXT, subject TEXT, gender TEXT)",
        );
        print("table student created");
      },
      onOpen: (n) {
        print("database opened");
      },
      onUpgrade: (d, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          // لو الجدول قديم ومفيهوش name نضيفه
          await d.execute("ALTER TABLE student ADD COLUMN name TEXT");
          print("Column name added");
        }
      },
    );
  }

  insertUser({
    required String name,
    required String email,
    required String password,
    required int age,
    required String grade,
    required String subject,
    required String gender,
  }) async {
    await db.transaction((txt) async {
      await txt.rawInsert(
        "INSERT INTO student (name, email, password, age, grade, subject, gender) VALUES (?, ?, ?, ?, ?, ?, ?)",
        [name, email, password, age, grade, subject, gender],
      ).then((i) {
        print("Inserted Row $i");
      }).catchError((e) {
        print("Error is $e");
      });
    });
  }

  updateStudent({
    required int userid,
    String? newName,
    String? newEmail,
    String? newPassword,
    int? newAge,
    String? newGrade,
    String? newSubject,
    String? newGender,
  }) async {
    await db.update(
      "student",
      {
        if (newName != null) "name": newName,
        if (newEmail != null) "email": newEmail,
        if (newPassword != null) "password": newPassword,
        if (newAge != null) "age": newAge,
        if (newGrade != null) "grade": newGrade,
        if (newSubject != null) "subject": newSubject,
        if (newGender != null) "gender": newGender,
      },
      where: "id = ?",
      whereArgs: [userid],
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


