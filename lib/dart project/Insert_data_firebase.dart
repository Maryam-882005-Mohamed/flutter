import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class InsertDataScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> insertData(BuildContext context) async {
    await FirebaseFirestore.instance.collection("users").add({
      "name": nameController.text,
      "age": int.tryParse(ageController.text) ?? 0,
      "email": emailController.text,
      "password": passwordController.text,
      "createdAt": DateTime.now(),
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Data inserted successfully!")),
    );
    nameController.clear();
    ageController.clear();
    emailController.clear();
    passwordController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Insert Data", style: TextStyle(color: Colors.black)),
        backgroundColor: Color(0xFFFFCA28),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildTextField("Enter Name", nameController),
            SizedBox(height: 20),
            _buildTextField("Enter Email", emailController),
            SizedBox(height: 20),
            _buildTextField("Enter Password", passwordController, obscure: true),
            SizedBox(height: 20),
            _buildTextField("Enter Age", ageController, type: TextInputType.number),
            SizedBox(height: 25),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFFCA28),
                foregroundColor: Colors.black,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => insertData(context),
              child: Text("Insert", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool obscure = false, TextInputType type = TextInputType.text}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: type,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.black),
        filled: true,
        fillColor: Colors.white.withOpacity(0.2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
