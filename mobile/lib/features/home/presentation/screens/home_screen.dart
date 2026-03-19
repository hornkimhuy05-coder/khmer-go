import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';

// TODO: Implement - Home screen with featured destinations
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.home)),
      body: const Center(
        child: Text('Home Screen - TODO: Implement'),
      ),
    );
  }
}
