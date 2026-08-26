import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  // StatefulWidget because we need to track what the user types and show/hide errors
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // ---------- STEP 1: A "Form" needs a key to control it ----------
  // Think of this key as a remote control that lets us tell the Form
  // "check yourself now" (validate) from anywhere in this file.
  final _formKey = GlobalKey<FormState>();

  // ---------- STEP 2: Controllers hold what the user actually typed ----------
  // Without these, we'd have no way to READ the text the user entered.
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // dispose() runs when this screen is closed/destroyed.
    // We MUST clean up controllers here, or they keep using memory forever (a "leak").
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ---------- STEP 3: Called only when the Login button is tapped ----------
  void _handleLogin() {
    // .validate() runs EVERY field's validator function below.
    // It returns true only if ALL fields pass their checks.
    if (_formKey.currentState!.validate()) {
      // If we get here, both email and password passed validation.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Logging in as ${_emailController.text}'),
        ),
      );
      // In a real app, this is where you'd call an API to actually log the user in.
    }
    // If validate() returns false, Flutter AUTOMATICALLY shows the error
    // messages under the broken fields — we don't need to do anything extra.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          // Form groups multiple fields together so they can ALL be validated
          // at once with a single button tap.
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ---------- EMAIL FIELD ----------
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                // Shows an email-friendly keyboard (with @ easily accessible)
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                // ---------- VALIDATION LOGIC ----------
                // Flutter calls this function automatically when validate() runs.
                // 'value' = whatever the user currently typed in this field.
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    // Rule 1: cannot be empty
                    return 'Email cannot be empty';
                  }
                  if (!value.contains('@')) {
                    // Rule 2: must contain @
                    return 'Enter a valid email (must contain @)';
                  }
                  return null; // null = "no error, this field is valid"
                },
              ),
              const SizedBox(height: 20),

              // ---------- PASSWORD FIELD ----------
              TextFormField(
                controller: _passwordController,
                obscureText: true, // Hides the typed characters (shows dots instead)
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password cannot be empty';
                  }
                  if (value.length < 6) {
                    // Rule: minimum 6 characters
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              // ---------- LOGIN BUTTON ----------
              ElevatedButton(
                onPressed: _handleLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Login',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}