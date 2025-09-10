import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset("assets/images/mrbee.png"),
        ),
        title: Text(
          "B4Book App",
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Row(
        children: [

          Container(
            width: 80,
            color: Colors.yellow.shade200,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(height: 40),

                  IconButton(
                    icon: Icon(Icons.person, color: Colors.orange),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AccountPage()),
                      );
                    },
                  ),
                  Text("Account", style: TextStyle(fontSize: 12)),


                  IconButton(
                    icon: Icon(Icons.settings, color: Colors.blue),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SettingsPage()),
                      );
                    },
                  ),
                  Text("Settings", style: TextStyle(fontSize: 12)),


                  IconButton(
                    icon: Icon(Icons.favorite, color: Colors.red),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FavouritesPage()),
                      );
                    },
                  ),
                  Text("Favourites", style: TextStyle(fontSize: 12)),


                  IconButton(
                    icon: Icon(Icons.card_giftcard, color: Colors.pink),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AccessoriesPage()),
                      );
                    },
                  ),
                  Text("Accessories", style: TextStyle(fontSize: 12)),


                  IconButton(
                    icon: Icon(Icons.sports_esports, color: Colors.green),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => GamePage()),
                      );
                    },
                  ),
                  Text("Bee-Game", style: TextStyle(fontSize: 12)),


                  IconButton(
                    icon: Icon(Icons.star, color: Colors.orange),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PointsPage()),
                      );
                    },
                  ),
                  Text("Points", style: TextStyle(fontSize: 12)),


                  IconButton(
                    icon: Icon(Icons.payment, color: Colors.brown),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PayPage()),
                      );
                    },
                  ),
                  Text("Pay", style: TextStyle(fontSize: 12)),


                  IconButton(
                    icon: Icon(Icons.info, color: Colors.purple),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AboutPage()),
                      );
                    },
                  ),
                  Text("About", style: TextStyle(fontSize: 12)),


                  IconButton(
                    icon: Icon(Icons.logout, color: Colors.black),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                  ),
                  Text("Log Out", style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ),


          Expanded(
            child: Container(
              color: Colors.white,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),


                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.yellow.shade100,
                      child: Icon(Icons.bug_report,
                          size: 60, color: Colors.black),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      child: Text("Bee - AI"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: StadiumBorder(),
                      ),
                    ),

                    const SizedBox(height: 40),


                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.yellow.shade100,
                      child: Icon(Icons.group,
                          size: 60, color: Colors.deepOrange),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      child: Text("Your Community"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: StadiumBorder(),
                      ),
                    ),

                    const SizedBox(height: 40),


                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.yellow.shade100,
                      child: Icon(Icons.video_call,
                          size: 60, color: Colors.blue),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      child: Text("Online Meetings"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: StadiumBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Account")),
      body: Center(child: Text("Account Page")),
    );
  }
}

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: Center(child: Text("Settings Page")),
    );
  }
}

class FavouritesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favourites")),
      body: Center(child: Text("Favourites Page")),
    );
  }
}

class AccessoriesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Accessories")),
      body: Center(child: Text("Accessories Page")),
    );
  }
}

class GamePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bee-Game")),
      body: Center(child: Text("Game Page")),
    );
  }
}

class PointsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Points")),
      body: Center(child: Text("Points Page")),
    );
  }
}

class PayPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pay")),
      body: Center(child: Text("Payment Page")),
    );
  }
}

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About")),
      body: Center(child: Text("About App")),
    );
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Center(child: Text("Login Screen")),
    );
  }
}
