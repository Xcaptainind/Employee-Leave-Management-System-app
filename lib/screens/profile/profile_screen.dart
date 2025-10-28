import 'package:flutter/material.dart';
import 'package:flutter_leave_app/main.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              // TODO: Add user image
              child: Icon(Icons.person, size: 60),
            ),
            const SizedBox(height: 16),
            const Text("Alex Johnson", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text("alex.johnson@email.com", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[700]
              ),
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              onPressed: () {
                final authService = Provider.of<MockAuthService>(context, listen: false);
                authService.logout();
                Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
              },
            ),
          ],
        ),
      ),
    );
  }
}
