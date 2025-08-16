import 'package:electronics/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {

  runApp(MyApp());
  // debugPaintSizeEnabled = true;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splashscreen(),
    );
  }
}
