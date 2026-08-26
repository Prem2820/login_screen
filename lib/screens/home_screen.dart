import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'report_screen.dart'; // Needed to navigate to the Report screen

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // ---------- LOGOUT LOGIC ----------
  // This clears the "notebook notes" so next app open shows Login screen again.
  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    // getInstance() opens the notebook so we can write/erase in it.

    await prefs.setBool('isLoggedIn', false);
    // Overwrites the note to say "not logged in anymore"
    await prefs.remove('email');
    // Erases the email note completely (optional, but clean)

    if (context.mounted) {
      // context.mounted checks the screen is still on-screen before navigating —
      // avoids a rare crash if the user backed out mid-operation.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        // pushReplacement (not push) REMOVES Home from history, so the user
        // can't press "back" and return to Home after logging out.
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome! You are logged in.',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 30),

            // ---------- NEW: NAVIGATE TO REPORT SCREEN ----------
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ReportScreen()),
                  // Regular push (not pushReplacement) — the user SHOULD be able
                  // to press back from Report screen and return to Home.
                );
              },
              icon: const Icon(Icons.camera_alt),
              label: const Text('Report an Issue'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }
}