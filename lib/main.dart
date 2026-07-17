import 'package:flutter/material.dart';

//import 'package:mobilelab2/screen/home.dart';
import 'package:workshop3_128/screen/item.dart';
import 'package:workshop3_128/screen/item.dart' show Item;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("CET App ID:128"),
          backgroundColor: Colors.orange,
          centerTitle: true,
        ), // AppBar
        //body: const Home(),
        body: const Item(),
      ), // Scaffold
    ); // MaterialApp
  }
}