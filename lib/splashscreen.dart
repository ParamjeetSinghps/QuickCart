import 'package:electronics/homescreen.dart';
import 'package:electronics/main.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatelessWidget {
  const Splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.grey,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png' ,width: 300,),

            Text("Welcome to Electronics Hub" ,
              style: TextStyle(fontWeight: FontWeight.bold , fontSize: 26),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
            },
              style:ElevatedButton.styleFrom(backgroundColor: Colors.lightBlueAccent,
                foregroundColor: Colors.black
              ), child: Text("Go to Home") ,
            )
          ],
        ),
      ),
    );
  }
}
