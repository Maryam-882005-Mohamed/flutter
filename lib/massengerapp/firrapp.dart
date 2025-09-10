import 'package:flutter/material.dart';

class firrapp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(" Massenger ")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  storyItem("assets/images/news.jpeg", "News"),
                  storyItem("assets/images/sports.jpeg", "Sports"),
                  storyItem("assets/images/learning.jpeg", "Learning"),
                  storyItem("assets/images/animi.jpeg", "Anime"),
                  storyItem("assets/images/novels.jpeg", "Novels"),
                  storyItem("assets/images/netflix.jpeg", "Netflix"),
                  storyItem("assets/images/robotics.jpeg", "Robotics"),


                ],
              ),
            ),
            chatItem("assets/images/pic1.jpeg", "Ali", "Hiiiii", "10:30 AM"),
            chatItem("assets/images/pic2.jpeg", "Sara", "Good morning", "09:00 AM"),
            chatItem("assets/images/pic3.jpeg", "Ahmed", "byeee", "8/23/2025"),
            chatItem("assets/images/pic4.jpeg", "Heba", "Thanks", "Yesterday"),
            chatItem("assets/images/pic5.jpeg", "hany", "How are you ", "10:30 AM"),
            chatItem("assets/images/pic6.jpeg", "mazen", "see you soon", "09:00 AM"),
            chatItem("assets/images/pic7.jpeg", "hagar", "good night", "8/23/2025"),
          ],
        ),
      ),
    );
  }


  Widget storyItem(String img, String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(img),
          ),
          SizedBox(height: 5),
          Text(text),
        ],
      ),
    );
  }


  Widget chatItem(String img, String name, String msg, String time) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundImage: AssetImage(img),
      ),
      title: Text(name),
      subtitle: Text(msg),
      trailing: Text(time),
    );
  }
}