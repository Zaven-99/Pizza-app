import 'package:flutter/material.dart';
import 'package:newapp/components/profile_header.dart';
import 'package:newapp/components/profile_menu_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          const ProfileHeader(name: "Иван", email: "ivan@test.com"),
          const SizedBox(height: 20),
          ProfileMenuItem(
            icon: Icons.history,
            title: "История заказов",
            onTap: () {},
          ),
          ProfileMenuItem(
            icon: Icons.settings,
            title: "Настройки",
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
