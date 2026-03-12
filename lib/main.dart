import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
//koding untuk screen 1(splash screennya)
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.menu_book, size: 100, color: Colors.green),
            SizedBox(height: 20),
            Text(
              "KnowHub",
              style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,),
            ),
            Text(
              "Learn Anything, Anywhere.",
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green,),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              child: Text("Start"),
            )
          ],
        ),
      ),
    );
  }
}
//sampai disini

//koding untuk screen kedua (login)
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 100, color: Colors.green),
            SizedBox(height: 20),
            Text( "Welcome Back",
              style: TextStyle(fontSize: 26,fontWeight: FontWeight.bold,),
            ),
            SizedBox(height: 30),
            TextField(
              decoration: InputDecoration(hintText: "Username",border: OutlineInputBorder(),),
            ),
            SizedBox(height: 15),
            TextField(obscureText: true,
              decoration: InputDecoration(hintText: "Password",
              border: OutlineInputBorder(),),
            ),
            SizedBox(height: 25),
            SizedBox(width: double.infinity,height: 50,child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green,),
                onPressed: () {Navigator.push(context,
                MaterialPageRoute(builder: (context) => HomePage()),);
                },
                child: Text("Start Learning"),
              ),)],
        ),),);
        }}
//sampai disini

//koding untuk screen ketiga (tampilan home/awal setelah login)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget courseCard(String title, String subtitle, String button) {
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(Icons.school, color: Colors.green, size: 35),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
          ),
          onPressed: () {},
          child: Text(button),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Hello, Jetria!"),
        backgroundColor: Colors.green,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search lessons...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
            SizedBox(height: 20),
           Column(
                 children: [
                  courseCard("Intro to Programming", "Python", "Resume"),
                  courseCard("Digital Design", "Palette", "Resume"),
                  courseCard("Marketing 101", "Chart", "Start"),
                   ],
                    )],),),
    );
  }
}
//sampai sini