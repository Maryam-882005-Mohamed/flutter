import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ShowDataScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Stream<QuerySnapshot> usersStream =
    FirebaseFirestore.instance.collection("users")
        .orderBy("createdAt", descending: true).snapshots();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Show Data", style: TextStyle(color: Colors.black)),
        backgroundColor: Color(0xFFFFCA28),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: usersStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Error loading data", style: TextStyle(color: Colors.redAccent)));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: Color(0xFFFFCA28)));
          }

          final data = snapshot.data!.docs;

          if (data.isEmpty) {
            return Center(child: Text("No data found!", style: TextStyle(color: Colors.white70)));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: data.length,
            itemBuilder: (context, index) {
              var user = data[index];
              return Card(
                color: Colors.orangeAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 5,
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xFFFFCA28),
                            child: Icon(Icons.person, color: Colors.black),
                          ),
                          SizedBox(width: 12),
                          Text(
                            user['name'],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text("Email: ${user['email']}", style: TextStyle(color: Colors.black)),
                      Text("Password: ${user['password']}", style: TextStyle(color: Colors.black)),
                      Text("Age: ${user['age']}", style: TextStyle(color: Colors.black)),
                      SizedBox(height: 8),
                      Text("Created At: ${user['createdAt'].toDate()}", style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
