import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taghyeer_test/providers/auth_providers.dart';
import '../../providers/theme_provider.dart';
import '../auth/login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    final user = authProvider.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (user != null) ...[
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(user['image']),
              ),
              const SizedBox(height: 10),
              Text("Username: ${user['username']}"),
              Text("Name: ${user['firstName']} ${user['lastName']}"),
              Text("Email: ${user['email']}"),
            ],
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Dark Mode"),
                Switch(
                  value: themeProvider.isDark,
                  onChanged: (_) {
                    themeProvider.toggleTheme();
                  },
                )
              ],
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                authProvider.logout();

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text("Logout"),
            )
          ],
        ),
      ),
    );
  }
}
