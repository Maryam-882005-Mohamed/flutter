import 'package:flutter/material.dart';
import '../../LocalDatabase/studentTable.dart';
import 'student_table.dart'; // Import StudentTable

class StudentUI extends StatefulWidget {
  @override
  _StudentUIState createState() => _StudentUIState();
}

class _StudentUIState extends State<StudentUI> {
  final StudentTable studentTable = StudentTable();

  // Controllers
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();
  final TextEditingController gradeCtrl = TextEditingController();
  final TextEditingController subjectCtrl = TextEditingController();
  final TextEditingController idCtrl = TextEditingController();
  final TextEditingController newPassCtrl = TextEditingController();

  // For password visibility toggle
  bool _obscurePassword = true;

  // Gender selection
  String? selectedGender;

  @override
  void initState() {
    super.initState();
    studentTable.createTable();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Register"),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Insert Section
            Text("Add Student", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            TextField(
              controller: emailCtrl,
              decoration: InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Icons.email),
              ),
            ),

            TextField(
              controller: passwordCtrl,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: "Password",
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
            ),

            TextField(
              controller: ageCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Age",
                prefixIcon: Icon(Icons.cake),
              ),
            ),

            TextField(
              controller: gradeCtrl,
              decoration: InputDecoration(
                labelText: "Grade",
                prefixIcon: Icon(Icons.grade),
              ),
            ),

            TextField(
              controller: subjectCtrl,
              decoration: InputDecoration(
                labelText: "Subject",
                prefixIcon: Icon(Icons.book),
              ),
            ),

            // Gender Dropdown
            SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: selectedGender,
              decoration: InputDecoration(
                labelText: "Gender",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              items: ["Male", "Female"].map((gender) {
                return DropdownMenuItem<String>(
                  value: gender,
                  child: Text(gender),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedGender = value;
                });
              },
            ),

            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (selectedGender == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please select gender")),
                  );
                  return;
                }

                studentTable.insertUser(
                  email: emailCtrl.text,
                  password: passwordCtrl.text,
                  age: int.parse(ageCtrl.text),
                  grade: gradeCtrl.text,
                  subject: subjectCtrl.text,
                  gender: selectedGender!,
                );
              },
              child: Text("Insert Student"),
            ),

            Divider(height: 30),

            // Update Section
            Text("Update Password", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: idCtrl,
              decoration: InputDecoration(
                labelText: "Student ID",
                prefixIcon: Icon(Icons.perm_identity),
              ),
            ),
            TextField(
              controller: newPassCtrl,
              decoration: InputDecoration(
                labelText: "New Password",
                prefixIcon: Icon(Icons.lock_reset),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                studentTable.updateStudent(
                  newPassword: newPassCtrl.text,
                  userid: int.parse(idCtrl.text),
                );
              },
              child: Text("Update Password"),
            ),

            Divider(height: 30),

            // Delete Section
            Text("Delete Student", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: idCtrl,
              decoration: InputDecoration(
                labelText: "Student ID",
                prefixIcon: Icon(Icons.delete),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                studentTable.deleteStudent(user_id: int.parse(idCtrl.text));
              },
              child: Text("Delete Student"),
            ),

            Divider(height: 30),

            // Show Section
            Text("Show Students", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: () {
                studentTable.showStudents();
              },
              child: Text("Show All Students"),
            ),
          ],
        ),
      ),
    );
  }
}





