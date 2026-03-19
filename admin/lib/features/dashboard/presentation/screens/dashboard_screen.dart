import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../shared/widgets/sidebar.dart';
import '../../../../shared/widgets/admin_app_bar.dart';
import '../widgets/stats_card.dart';

// TODO: Implement - Admin dashboard screen
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdminAppBar(title: AppStrings.dashboard),
      drawer: const Sidebar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.dashboard,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            const Row(
              children: [
                Expanded(
                  child: StatsCard(
                    title: AppStrings.totalUsers,
                    value: '0',
                    icon: Icons.people,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: StatsCard(
                    title: AppStrings.totalBookings,
                    value: '0',
                    icon: Icons.book_online,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: StatsCard(
                    title: AppStrings.revenue,
                    value: '\$0',
                    icon: Icons.attach_money,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
