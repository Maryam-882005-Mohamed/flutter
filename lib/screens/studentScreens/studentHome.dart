import 'package:flutter/material.dart';
import '../../LocalDatabase/studentTable.dart';
import 'student_table.dart';

class StudentScreen extends StatefulWidget {
  @override
  _StudentScreenState createState() => _StudentScreenState();
}

class _StudentScreenState extends State<StudentScreen> {
  final StudentTable studentTable = StudentTable();
  List<Map<String, dynamic>> students = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await studentTable.createTable();
    final data = await studentTable.db.rawQuery("SELECT * FROM student");
    setState(() {
      students = List<Map<String, dynamic>>.from(data);
    });
  }

  // Insert Dialog
  void _insertStudent() {
    final emailController = TextEditingController();
    final nameController = TextEditingController();
    final passwordController = TextEditingController();
    final ageController = TextEditingController();
    final gradeController = TextEditingController();
    final subjectController = TextEditingController();
    final genderController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Student"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: emailController, decoration: InputDecoration(labelText: "Email")),
              TextField(controller: passwordController, decoration: InputDecoration(labelText: "Password")),
              TextField(controller: ageController, decoration: InputDecoration(labelText: "Age"), keyboardType: TextInputType.number),
              TextField(controller: gradeController, decoration: InputDecoration(labelText: "Grade")),
              TextField(controller: subjectController, decoration: InputDecoration(labelText: "Subject")),
              TextField(controller: nameController, decoration: InputDecoration(labelText: "Name")),
              TextField(controller: genderController, decoration: InputDecoration(labelText: "Gender")),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              await studentTable.insertUser(
                name: nameController.text,
                email: emailController.text,
                password: passwordController.text,
                age: int.tryParse(ageController.text) ?? 0,
                grade: gradeController.text,
                subject: subjectController.text,
                gender: genderController.text,
              );
              Navigator.pop(context);
              _loadData();
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }

  // Update Dialog
  void _updateStudent(Map student) {
    final passwordController = TextEditingController(text: student['password']);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Update Password"),
        content: TextField(
          controller: passwordController,
          decoration: InputDecoration(labelText: "New Password"),
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              await studentTable.updateStudent(
                newPassword: passwordController.text,
                userid: student['id'],
              );
              Navigator.pop(context);
              _loadData();
            },
            child: Text("Update"),
          ),
        ],
      ),
    );
  }

  // Show Student Details
  void _showStudentDetails(Map student) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Student Details"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("ID: ${student['id']}"),
            Text("Email: ${student['email']}"),
            Text("Password: ${student['password']}"),
            Text("Age: ${student['age']}"),
            Text("Grade: ${student['grade']}"),
            Text("Subject: ${student['subject']}"),
            Text("Gender: ${student['gender']}"),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Close"))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Manager")),
      body: students.isEmpty
          ? Center(child: Text("No Students Found"))
          : ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return ListTile(
            leading: GestureDetector(
              onTap: () => _showStudentDetails(student),
              child: CircleAvatar(
                child: Text("${student['id']}"),
              ),
            ),
            title: Text(student['email']),
            subtitle: Text("Grade: ${student['grade']}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _updateStudent(student),
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    await studentTable.deleteStudent(user_id: student['id']);
                    _loadData();
                  },
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _insertStudent,
        child: Icon(Icons.add),
      ),
    );
  }
}
