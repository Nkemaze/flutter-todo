import 'package:flutter/material.dart';
import 'firebase_service.dart';

/// This is the Register Page where new users can create an account.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // TextEditingControllers help us get the text from the TextFields.
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // We create an instance of our FirebaseService to use its signUp function.
  final FirebaseService _firebaseService = FirebaseService();

  // This boolean helps us show a loading spinner while waiting for Firebase.
  bool _isLoading = false;

  /// This function handles the registration process.
  void _register() async {
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();

    // Basic validation: Check if fields are empty.
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both email and password.')),
      );
      return;
    }

    // Start loading
    setState(() {
      _isLoading = true;
    });

    try {
      // Attempt to sign up using our Firebase service.
      await _firebaseService.signUp(email, password);

      // If successful, we pop the RegisterPage to go back to the AuthGate,
      // which will now show the HomePage because the user is logged in.
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration Successful!')),
        );
      }
    } catch (e) {
      // If there's an error (e.g., email already in use), show it in a SnackBar.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      // Stop loading
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar is the top bar of the app.
      appBar: AppBar(
        title: const Text('Create Account'),
      ),
      // Padding adds space around our widgets.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // TextField for Email.
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16), // Adds vertical space.
            // TextField for Password.
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true, // Hides the password characters.
            ),
            const SizedBox(height: 24),
            // ElevatedButton is a button with a background color.
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _register,
                    child: const Text('Register'),
                  ),
            // TextButton for navigating back to Login.
            TextButton(
              onPressed: () {
                // Pop goes back to the previous screen (Login Page).
                Navigator.pop(context);
              },
              child: const Text('Already have an account? Login here'),
            ),
          ],
        ),
      ),
    );
  }
}
