import 'package:flutter/material.dart';
import 'package:internet_connection_app/ConnectivityWidget.dart';
import 'package:internet_connection_app/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ConnectivityWidget(),
    );
  }
}

