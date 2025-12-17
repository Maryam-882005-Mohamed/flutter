import 'package:flutter/material.dart';
import 'showdata_firebase.dart';
import 'insert_data_firebase.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Firebase App",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFFFFCA28),
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.orange.shade100,
              backgroundImage: AssetImage("assets/images/firebase.png"),
            ),
            SizedBox(height: 40),

            _buildCard(
              context,
              title: "Insert Data",
              icon: Icons.add_circle,
              gradient: LinearGradient(
                colors: [Color(0xFFFFCA28), Color(0xFFFF9800)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              page: InsertDataScreen(),
            ),
            SizedBox(height: 30),


            _buildCard(
              context,
              title: "Show Data",
              icon: Icons.list_alt,
              gradient: LinearGradient(
                colors: [Color(0xFFE53935), Color(0xFFFF7043)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              page: ShowDataScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
      BuildContext context, {
        required String title,
        required IconData icon,
        required Gradient gradient,
        required Widget page,
      }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        height: 140,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: ListTile(
            leading: Icon(icon, color: Colors.white, size: 40),
            title: Text(
              title,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios, color: Colors.white70),
          ),
        ),
      ),
    );
  }
}
