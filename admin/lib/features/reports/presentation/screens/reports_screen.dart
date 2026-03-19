import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../shared/widgets/sidebar.dart';
import '../../../../shared/widgets/admin_app_bar.dart';

// TODO: Implement - Reports and analytics screen
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdminAppBar(title: AppStrings.reports),
      drawer: const Sidebar(),
      body: const Center(
        child: Text('Reports Screen - TODO: Implement'),
      ),
    );
  }
}
