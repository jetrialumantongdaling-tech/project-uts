import 'package:flutter/material.dart';

void main() {
  runApp(const MyHomePage(title: "Aplikasi Jahit",));
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


 

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Aplikasi Jahit",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.red,
        ),
        body: Column(
          children: [
            Row(
              children: [
                Text("INI CONTOH"),
                 Text("IYA BENAR", style: TextStyle(color: Colors.amber),),
                FilledButton(onPressed: (){}, child: Text("Tekan saya"))
              ],
            ),
            Text("HAHAHIHI"),
             Text("HAHAHIHI 222"),
              FilledButton(
                onPressed: (){
                
              }, child: Text("KLIK SAYA"))
          ], 
        ),
    );
  }
}