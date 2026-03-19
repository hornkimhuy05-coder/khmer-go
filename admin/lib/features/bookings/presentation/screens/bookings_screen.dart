import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../shared/widgets/sidebar.dart';
import '../../../../shared/widgets/admin_app_bar.dart';

// TODO: Implement - Bookings management screen
class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdminAppBar(title: AppStrings.bookings),
      drawer: const Sidebar(),
      body: const Center(
        child: Text('Bookings Screen - TODO: Implement'),
      ),
    );
  }
}
