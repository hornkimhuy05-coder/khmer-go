import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../shared/widgets/sidebar.dart';
import '../../../../shared/widgets/admin_app_bar.dart';

// TODO: Implement - Users management screen
class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdminAppBar(title: AppStrings.users),
      drawer: const Sidebar(),
      body: const Center(
        child: Text('Users Screen - TODO: Implement'),
      ),
    );
  }
}
