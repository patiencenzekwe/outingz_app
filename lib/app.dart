import 'package:flutter/material.dart';
import 'constants/app_colors.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding.dart';

class OutingzApp extends StatelessWidget {
  const OutingzApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Outingz User App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: const TextTheme(
          labelLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
          labelSmall: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w300,
            color: Colors.grey,
          ),
        ),
      ),
      home: const AuthenticationRootWidget(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/onboarding': (context) => const AuthenticationRootWidget(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
