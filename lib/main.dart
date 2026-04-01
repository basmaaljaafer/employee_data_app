import 'package:flutter/material.dart';
import 'pages/login_page.dart';

/*
  Employee Data App:
  Login → Employee List → Employee Details
  Data loaded from API 
*/

void main() {
  runApp(const EmployeeDataApp());
}

class EmployeeDataApp extends StatelessWidget {
  const EmployeeDataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: Color.fromARGB(255, 232, 239, 247),
        primaryColor: Color.fromARGB(255, 58, 77, 95),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 58, 77, 95),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 58, 77, 95),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),

      home: LoginPage(),
    );
  }
}
