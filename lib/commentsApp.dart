import 'package:flutter/material.dart';
import 'package:untitled/services/api_services_comments.dart';

class CommentsApp extends StatefulWidget {
  @override
  State<CommentsApp> createState() => _CommentsApp();
}

class _CommentsApp extends State<CommentsApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Comments App',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: FutureBuilder(
        future: ApiService().getComments(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No comments available'));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final comment = snapshot.data![index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(comment.id.toString()),
                  ),
                  title: Text(comment.name),
                  subtitle: Text(comment.email),
                );
              },
            );
          }
        },
      ),
    );
  }
}
