/*
  Employee Detail Page: 
  Shows employee personal card
  Data comes from API
  Displays:
   profile circle , name, email and full employee information inside card
*/

import 'package:flutter/material.dart';

class EmployeeDetailPage extends StatelessWidget {
  final Map employee;

  const EmployeeDetailPage({super.key, required this.employee});

  //if value is null return "-"
  String _safe(dynamic v) => (v == null) ? "-" : v.toString();

  @override
  Widget build(BuildContext context) {
    final address = (employee["address"] ?? {}) as Map;
    final company = (employee["company"] ?? {}) as Map;

    return Scaffold(
      appBar: AppBar(title: const Text("Employee Card")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            CircleAvatar(
              radius: 42,
              backgroundColor: Color.fromARGB(255, 58, 77, 95),
              child: Text(
                // first letter from name
                employee["name"][0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),

                /*
              // person icon
              child: Icon(Icons.person, color: Colors.white),
              */
              ),
            ),

            const SizedBox(height: 16),

            // employee name
            Text(
              _safe(employee["name"]),
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            // employee card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // detils
                    _row("ID", _safe(employee["id"])),
                    _row("Username", _safe(employee["username"])),
                    _row("Email", _safe(employee["email"])),
                    _row("Phone", _safe(employee["phone"])),
                    _row("Website", _safe(employee["website"])),

                    const Divider(height: 35),
                    // company
                    _row("Company", _safe(company["name"])),
                    _row("Catch Phrase", _safe(company["catchPhrase"])),
                    _row("Business", _safe(company["bs"])),

                    const Divider(height: 35),
                    // address
                    _row("Street", _safe(address["street"])),
                    _row("Suite", _safe(address["suite"])),
                    _row("City", _safe(address["city"])),
                    _row("Zipcode", _safe(address["zipcode"])),

                    const Divider(height: 35),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // reusable row
  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
