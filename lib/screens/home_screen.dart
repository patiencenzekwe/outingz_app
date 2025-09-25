import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Outingz Events'),
        backgroundColor: AppColors.red[700],
      ),
      body: const Center(
        child: Text('Welcome to Outingz Home!'),
      ),
    );
  }
}
