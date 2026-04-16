import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String email;

  const ProfileHeader({super.key, required this.name, required this.email});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
        const SizedBox(height: 10),
        Text(name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(email, style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
