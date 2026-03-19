import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../shared/widgets/sidebar.dart';
import '../../../../shared/widgets/admin_app_bar.dart';

// TODO: Implement - Settings screen
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdminAppBar(title: AppStrings.settings),
      drawer: const Sidebar(),
      body: const Center(
        child: Text('Settings Screen - TODO: Implement'),
      ),
    );
  }
}
