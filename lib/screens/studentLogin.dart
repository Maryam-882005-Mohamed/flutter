import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/cubit/studentCubit/studentLogic.dart';

import '../cubit/studentCubit/studentState.dart'; // Assuming this is the path to your StudentLogic file

// Main Screen: A creative dashboard with animated cards for each feature.
// Each button navigates to a dedicated page for that operation, making each "alone".
// Features: Smooth animations, gradient backgrounds, icons, and responsive design.
// Initializes the database table on first load.

class StudentManagementScreen extends StatefulWidget {
  @override
  _StudentManagementScreenState createState() => _StudentManagementScreenState();
}

class _StudentManagementScreenState extends State<StudentManagementScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();

    // Initialize the database table on app start
    context.read<StudentLogic>().createTable().then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Database initialized successfully!')),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Management System'),
        backgroundColor: Colors.blue.shade700,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade700, Colors.purple.shade600],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: BlocListener<StudentLogic, StudentState>(
          listener: (context, state) {
            if (state is CreateStudent) {
              // Already handled in init, but can add more if needed
            }
          },
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              children: [
                _buildFeatureCard(
                  context,
                  'Add Student',
                  Icons.person_add,
                  Colors.green,
                      () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => InsertStudentPage()),
                  ),
                ),
                _buildFeatureCard(
                  context,
                  'Update Student',
                  Icons.edit,
                  Colors.orange,
                      () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => UpdateStudentPage()),
                  ),
                ),
                _buildFeatureCard(
                  context,
                  'Delete Student',
                  Icons.delete,
                  Colors.red,
                      () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DeleteStudentPage()),
                  ),
                ),
                _buildFeatureCard(
                  context,
                  'View Students',
                  Icons.list,
                  Colors.blue,
                      () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ViewStudentsPage()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      VoidCallback onTap,
      ) {
    return ScaleTransition(
      scale: _animation,
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [color.withOpacity(0.1), color.withOpacity(0.3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 48,
                  color: color,
                ),
                SizedBox(height: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Insert Student Page: Dedicated form page with validation and creative input fields.
// Features: Animated form fields, validation, success animation.

class InsertStudentPage extends StatefulWidget {
  @override
  _InsertStudentPageState createState() => _InsertStudentPageState();
}

class _InsertStudentPageState extends State<InsertStudentPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _gradeController;
  late TextEditingController _subjectController;
  late TextEditingController _genderController;
  int _age = 0;
  late AnimationController _successController;
  late Animation<double> _successAnimation;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _gradeController = TextEditingController();
    _subjectController = TextEditingController();
    _genderController = TextEditingController();
    _successController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _successAnimation = CurvedAnimation(parent: _successController, curve: Curves.bounceOut);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _gradeController.dispose();
    _subjectController.dispose();
    _genderController.dispose();
    _successController.dispose();
    super.dispose();
  }

  Future<void> _insertStudent() async {
    if (_formKey.currentState!.validate()) {
      final bloc = context.read<StudentLogic>();
      final result = await bloc.insertUser(
        email: _emailController.text,
        password: _passwordController.text,
        age: _age,
        grade: _gradeController.text,
        subject: _subjectController.text,
        gender: _genderController.text,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result)),
      );
      if (result.contains('Inserted')) {
        _successController.forward().then((_) => _successController.reverse());
        _clearForm();
      }
    }
  }

  void _clearForm() {
    _emailController.clear();
    _passwordController.clear();
    _gradeController.clear();
    _subjectController.clear();
    _genderController.clear();
    setState(() => _age = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Student'),
        backgroundColor: Colors.green,
      ),
      body: BlocListener<StudentLogic, StudentState>(
        listener: (context, state) {
          if (state is InsertStudent) {
            // Can add more UI feedback here if needed
          }
        },
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  AnimatedBuilder(
                    animation: _successAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _successAnimation.value,
                        child: Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 80,
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  _buildAnimatedTextField(_emailController, 'Email', Icons.email, TextInputType.emailAddress),
                  _buildAnimatedTextField(_passwordController, 'Password', Icons.lock, TextInputType.visiblePassword),
                  _buildSliderForAge(),
                  _buildAnimatedTextField(_gradeController, 'Grade', Icons.school, TextInputType.text),
                  _buildAnimatedTextField(_subjectController, 'Subject', Icons.book, TextInputType.text),
                  _buildAnimatedTextField(_genderController, 'Gender (M/F)', Icons.person, TextInputType.text),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _insertStudent,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: Text('Add Student', style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedTextField(
      TextEditingController controller,
      String label,
      IconData icon,
      TextInputType keyboardType,
      ) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 600),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 50 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: TextFormField(
              controller: controller,
              keyboardType: keyboardType,
              validator: (value) => value!.isEmpty ? 'Required' : null,
              decoration: InputDecoration(
                labelText: label,
                prefixIcon: Icon(icon),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSliderForAge() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 800),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 50 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: Column(
              children: [
                Text('Age: ${_age.toString()}', style: TextStyle(fontSize: 16)),
                Slider(
                  value: _age.toDouble(),
                  min: 0,
                  max: 100,
                  divisions: 100,
                  onChanged: (value) => setState(() => _age = value.toInt()),
                  activeColor: Colors.green,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Update Student Page: Form to input user ID and new password.
// Features: Simple form with validation, creative loading indicator.

class UpdateStudentPage extends StatefulWidget {
  @override
  _UpdateStudentPageState createState() => _UpdateStudentPageState();
}

class _UpdateStudentPageState extends State<UpdateStudentPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _passwordController;
  late TextEditingController _idController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController();
    _idController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _idController.dispose();
    super.dispose();
  }

  Future<void> _updateStudent() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      final bloc = context.read<StudentLogic>();
      final id = int.parse(_idController.text);
      final result = await bloc.updateStudent(
        newPassword: _passwordController.text,
        userid: id,
      );
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result)),
      );
      if (result.contains('Updated')) {
        _clearForm();
      }
    }
  }

  void _clearForm() {
    _passwordController.clear();
    _idController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Student Password'),
        backgroundColor: Colors.orange,
      ),
      body: BlocListener<StudentLogic, StudentState>(
        listener: (context, state) {
          if (state is UpdateStudent) {
            // Feedback handled in snackbar
          }
        },
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.edit, size: 80, color: Colors.orange),
                SizedBox(height: 20),
                TextFormField(
                  controller: _idController,
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isEmpty ? 'Enter Student ID' : null,
                  decoration: InputDecoration(
                    labelText: 'Student ID',
                    prefixIcon: Icon(Icons.numbers),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  validator: (value) => value!.isEmpty ? 'Enter New Password' : null,
                  decoration: InputDecoration(
                    labelText: 'New Password',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                SizedBox(height: 20),
                _isLoading
                    ? CircularProgressIndicator(color: Colors.orange)
                    : ElevatedButton(
                  onPressed: _updateStudent,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: Text('Update', style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Delete Student Page: Input for user ID with confirmation dialog.
// Features: Confirmation dialog for safety, red-themed destructive action.

class DeleteStudentPage extends StatefulWidget {
  @override
  _DeleteStudentPageState createState() => _DeleteStudentPageState();
}

class _DeleteStudentPageState extends State<DeleteStudentPage> {
  late TextEditingController _idController;

  @override
  void initState() {
    super.initState();
    _idController = TextEditingController();
  }

  @override
  void dispose() {
    _idController.dispose();
    super.dispose();
  }

  Future<void> _deleteStudent() async {
    if (_idController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Enter Student ID'), backgroundColor: Colors.red),
      );
      return;
    }
    final id = int.parse(_idController.text);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirm Delete'),
        content: Text('Are you sure you want to delete student ID $id?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      final bloc = context.read<StudentLogic>();
      final result = await bloc.deleteStudent(user_id: id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result), backgroundColor: Colors.red),
      );
      _idController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Delete Student'),
        backgroundColor: Colors.red,
      ),
      body: BlocListener<StudentLogic, StudentState>(
        listener: (context, state) {
          if (state is DeleteStudent) {
            // Feedback in snackbar
          }
        },
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.delete_forever, size: 80, color: Colors.red),
              SizedBox(height: 20),
              TextFormField(
                controller: _idController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Student ID',
                  prefixIcon: Icon(Icons.numbers, color: Colors.red),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _deleteStudent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: Text('Delete', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// View Students Page: Displays list of students in a creative ListView.
// Features: Pull-to-refresh, search bar, card-based list items.

class ViewStudentsPage extends StatefulWidget {
  @override
  _ViewStudentsPageState createState() => _ViewStudentsPageState();
}

class _ViewStudentsPageState extends State<ViewStudentsPage> {
  late TextEditingController _searchController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refreshStudents() async {
    await context.read<StudentLogic>().showStudent();
  }

  List<Map> _filterStudents(List<Map> students) {
    if (_searchQuery.isEmpty) return students;
    return students.where((student) =>
    student['email'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
        student['grade'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
        student['subject'].toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('View Students'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _refreshStudents,
          ),
        ],
      ),
      body: BlocListener<StudentLogic, StudentState>(
        listener: (context, state) {
          if (state is ShowStudent) {
            setState(() {}); // Trigger rebuild to show updated list
          }
        },
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.0),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  labelText: 'Search Students',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refreshStudents,
                child: FutureBuilder<List<Map>>(
                  future: context.read<StudentLogic>().showStudent(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    final students = _filterStudents(context.read<StudentLogic>().students);
                    if (students.isEmpty) {
                      return Center(child: Text('No students found.'));
                    }
                    return ListView.builder(
                      itemCount: students.length,
                      itemBuilder: (context, index) {
                        final student = students[index];
                        return Card(
                          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          elevation: 4,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blue,
                              child: Text(
                                student['gender']?.toString().toUpperCase() ?? 'U',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text('ID: ${student['id']}'),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Email: ${student['email']}'),
                                Text('Age: ${student['age']} | Grade: ${student['grade']}'),
                                Text('Subject: ${student['subject']}'),
                              ],
                            ),
                            trailing: Icon(Icons.info, color: Colors.blue),
                            onTap: () {
                              // Optional: Show more details in a dialog
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text('Student Details'),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('ID: ${student['id']}'),
                                      Text('Email: ${student['email']}'),
                                      Text('Password: ${student['password']}'), // In real app, don't show password
                                      Text('Age: ${student['age']}'),
                                      Text('Grade: ${student['grade']}'),
                                      Text('Subject: ${student['subject']}'),
                                      Text('Gender: ${student['gender']}'),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('Close'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// To use this in your app, wrap the StudentManagementScreen with BlocProvider:
//
// BlocProvider(
//   create: (context) => StudentLogic(),
//   child: StudentManagementScreen(),
// )