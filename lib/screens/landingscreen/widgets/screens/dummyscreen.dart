import 'package:flutter/material.dart';





class CreateEventScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _buildScreen("Create Event Screen", Icons.add_circle);
  }
}

class MyEventsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _buildScreen("My Events Screen", Icons.confirmation_number);
  }
}

// class ProfileScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return _buildScreen("Profile Screen", Icons.person);
//   }
// }

Widget _buildScreen(String title, IconData icon) {
  return Container(
    color: Colors.black,
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: Colors.orange,
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}