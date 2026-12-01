import 'package:flutter/material.dart';

import 'pages/dashboard_page.dart';
import 'pages/login_page.dart';
import 'pages/room_list_page.dart';
import 'pages/signup_page.dart';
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
        '/dashboard': (context) => const DashboardPage(),
        '/rooms': (context) => const RoomListPage(),
      },
    );
  }
}
