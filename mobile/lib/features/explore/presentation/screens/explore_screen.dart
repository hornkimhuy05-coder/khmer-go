import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';

// TODO: Implement - Explore destinations screen
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.explore)),
      body: const Center(
        child: Text('Explore Screen - TODO: Implement'),
      ),
    );
  }
}
