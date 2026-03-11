import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String username;
  final String nim;
  final String hobby;

  const ProfilePage({
    super.key,
    required this.username,
    required this.nim,
    required this.hobby,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 20),
            Text("Username: $username", style: const TextStyle(fontSize: 20)),
            Text("NIM: $nim", style: const TextStyle(fontSize: 20)),
            Text("Hobby: $hobby", style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
