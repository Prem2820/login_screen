import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // ---------- CHECK THE "NOTEBOOK" BEFORE DECIDING WHICH SCREEN TO SHOW ----------
  // This reads whether isLoggedIn was saved as true during a previous session.
  Future<bool> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    // Opens the same notebook the Login screen wrote into earlier.

    return prefs.getBool('isLoggedIn') ?? false;
    // getBool() reads the note. If it was NEVER written (first time opening the
    // app, or after a logout that removed it), it returns null — so '?? false'
    // means "if there's no note at all, treat it as false (not logged in)."
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Screen App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),

      // ---------- FutureBuilder decides which screen to show ----------
      // Checking the notebook takes a tiny bit of time (it's async), so we
      // can't just say "if loggedIn show Home" instantly — we have to WAIT
      // for the check to finish first, exactly like our earlier API examples.
      home: FutureBuilder<bool>(
        future: _checkLoginStatus(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // While we're still checking the notebook, show a blank loading screen
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // By now, snapshot.data holds either true or false
          final bool isLoggedIn = snapshot.data ?? false;

          if (isLoggedIn) {
            return const HomeScreen(); // Notebook said "logged in" -> skip Login
          } else {
            return const LoginScreen(); // No note, or note says false -> show Login
          }
        },
      ),
    );
  }
}