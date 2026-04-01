import 'package:flutter/material.dart';
import 'employee_list_page.dart';

/*
  Login Page:
  Simple login screen
  User enter email & password
  Fake validation
*/

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App title
      appBar: AppBar(title: const Text('Employee Data')),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Login',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // Email input
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),

            const SizedBox(height: 15),

            // Password input
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),

            const SizedBox(height: 20),

            // Login button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Fake login
                  if (emailController.text.trim() == "basma" &&
                      passwordController.text.trim() == "1111") {
                    // Navigate to employee list page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EmployeeListPage(),
                      ),
                    );
                  } else {
                    // error message
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Wrong login")),
                    );
                  }
                },
                child: const Text('Login'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
