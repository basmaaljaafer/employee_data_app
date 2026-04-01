import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'employee_detail_page.dart';

/*
  Employee List Page:
  Fetch employees from API
  Show employee names in list
  When click on name, open employee detail card
*/

class EmployeeListPage extends StatefulWidget {
  const EmployeeListPage({super.key});

  @override
  State<EmployeeListPage> createState() => _EmployeeListPageState();
}

class _EmployeeListPageState extends State<EmployeeListPage> {
  List employees = [];

  // Fetch data from API
  Future<void> fetchEmployees() async {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/users"),
    );

    if (response.statusCode == 200) {
      setState(() {
        employees = jsonDecode(response.body);
      });
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to load employees (${response.statusCode})"),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    fetchEmployees();
  }

  @override
  Widget build(BuildContext context) {
    Widget bodyContent;

    // loading
    if (employees.isEmpty) {
      bodyContent = const Center(child: CircularProgressIndicator());
    } else {
      //show employee list
      bodyContent = ListView.builder(
        itemCount: employees.length,
        itemBuilder: (context, index) {
          final emp = employees[index];

          return ListTile(
            /*
            // person icon
            leading: const CircleAvatar(
              backgroundColor: Color.fromARGB(255, 58, 77, 95),
              child: Icon(Icons.person, color: Colors.white),
            ),
            */
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 58, 77, 95),
              child: Text(
                // first letter from name
                emp["name"][0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // show only name
            title: Text(emp["name"]),

            // click, go to detail
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EmployeeDetailPage(employee: emp),
                ),
              );
            },
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Employees")),
      body: bodyContent,
    );
  }
}
