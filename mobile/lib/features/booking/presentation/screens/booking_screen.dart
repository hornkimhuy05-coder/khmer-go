import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';

// TODO: Implement - Booking screen UI
class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.bookings)),
      body: const Center(
        child: Text('Bookings Screen - TODO: Implement'),
      ),
    );
  }
}
