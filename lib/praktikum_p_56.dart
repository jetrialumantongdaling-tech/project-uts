import 'package:flutter/material.dart';

void main() {
  runApp(const MainPage());
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});


  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white, 
          border: Border(
            top: BorderSide(
              width: 2, 
              color: Colors.
              grey))),
        padding: EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(onPressed: (){}, icon: Icon(Icons.home)),
            IconButton(onPressed: (){}, icon: Icon(Icons.search)),
            IconButton(onPressed: (){}, icon: Icon(Icons.photo)),
            IconButton(onPressed: (){}, icon: Icon(Icons.notifications)),
            IconButton(onPressed: (){}, icon: Icon(Icons.person)),    
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white
        ),
        child: Column(
        children: [


          // SECTION 1 ----------------------------------------------------------------------
          // Start Section Logo & Icon Header
          Padding(
            padding: EdgeInsets.only(top: 20),
           child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            //logo
            Padding(
              padding: EdgeInsets.only(left:20), 
            child:   Image.asset("assets/image/logo_instagram.png",height:30,),
            ),
            // Icon Right
            Row(
              children: [
                 IconButton(onPressed: (){}, icon: Icon(Icons.add_box)),
                 IconButton(onPressed: (){}, icon: Icon(Icons.notifications)),
                 IconButton(onPressed: (){}, icon: Icon(Icons.message))
              ],
            )
          ],)),
          // End Section Logo & Icon Header
          // SECTION 1 ----------------------------------------------------------------------



          // SECTION 2 ----------------------------------------------------------------------
          // Start Section Story
          Padding(
            padding: EdgeInsetsGeometry.only(top: 20),
          
           child: Row(
           children: [
            
            //Image 1
            Container(
              margin: EdgeInsets.only(left: 20),
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Colors.redAccent, width: 2)
              ),
              child: Padding(
                padding: EdgeInsetsGeometry.all(2),   
                child: ClipOval(
                child: Image.asset("assets/image/pp.jpg"),
              ),
            )),

            //Image 2
            Container(
              margin: EdgeInsets.only(left: 20),
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Colors.redAccent, width: 2)
              ),
              child: Padding(
                padding: EdgeInsetsGeometry.all(2),   
                child: ClipOval(
                child: Image.asset("assets/image/ppp.jpg", fit: BoxFit.fitHeight,),
              ),
            )),
          ],
          )
          )
           // SECTION 2 ---------------------------------------------------------------------









        ],
      )),
      ));
  }
}