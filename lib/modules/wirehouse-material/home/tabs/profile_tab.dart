import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/logo.png'),
            ),
            SizedBox(height: 16),
            Text(
              'Muhammad Muslim',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text('Admin Sistem Bon & Stok'),
          ],
        ),
      ),
    );
  }
}
