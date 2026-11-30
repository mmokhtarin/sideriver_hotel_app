import 'package:flutter/material.dart';

import 'pages/signup_page.dart';
import 'pages/login_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SideRiverHotelApp());
}

class SideRiverHotelApp extends StatelessWidget {
  const SideRiverHotelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SideRiver Hotel',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/signup',
      routes: {
        '/signup': (context) => const SignupPage(),
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) =>
            const _PlaceholderPage(title: 'Dashboard Page'),
        '/rooms': (context) => const _PlaceholderPage(title: 'Room List Page'),
      },
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title — Coming Next!')),
    );
  }
}
