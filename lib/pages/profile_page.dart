import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String username;
  const ProfilePage({required this.username, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile Page"), actions: const []),
      body: Column(
        children: [
          Text('Username : $username'),
          Text('Nama : Ikhsan Fillah Hidayat'),
          Text('Nim : 123230219'),
          Text('Hobi : main game'),
        ],
      ),
    );
  }
}
