import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // Points to the Login Screen file inside lib/screens/

void main() {
  runApp(const MyApp()); // Starts the whole app
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Screen App',
      debugShowCheckedModeBanner: false, // Hides the red "DEBUG" ribbon
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginScreen(), // App opens directly on the Login screen
    );
  }
}