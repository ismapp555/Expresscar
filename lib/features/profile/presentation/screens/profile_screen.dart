
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/features/auth/data/services/auth_service.dart';
import 'package:myapp/features/user/data/models/user_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Replace with actual user data from your AuthService or user provider
    final user = UserModel(
      uid: '123', // Example UID
      email: 'test@example.com', // Example Email
      displayName: 'Test User', // Example Display Name
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              final authService = Provider.of<AuthService>(context, listen: false);
              authService.logOut();
              // The router will automatically redirect to the login screen
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Email:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              user.email,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            const Text(
              'Display Name:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              user.displayName,
              style: const TextStyle(fontSize: 16),
            ),
            // Add other user details here
          ],
        ),
      ),
    );
  }
}
