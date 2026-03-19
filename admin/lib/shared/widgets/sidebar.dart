import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_routes.dart';

// TODO: Implement - Admin sidebar navigation
class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.sidebar,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: AppColors.primaryDark),
            child: Text(
              AppStrings.appName,
              style: TextStyle(color: AppColors.sidebarText, fontSize: 24),
            ),
          ),
          _SidebarItem(
            icon: Icons.dashboard,
            label: AppStrings.dashboard,
            route: AppRoutes.dashboard,
          ),
          _SidebarItem(
            icon: Icons.people,
            label: AppStrings.users,
            route: AppRoutes.users,
          ),
          _SidebarItem(
            icon: Icons.book_online,
            label: AppStrings.bookings,
            route: AppRoutes.bookings,
          ),
          _SidebarItem(
            icon: Icons.bar_chart,
            label: AppStrings.reports,
            route: AppRoutes.reports,
          ),
          _SidebarItem(
            icon: Icons.settings,
            label: AppStrings.settings,
            route: AppRoutes.settings,
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String route;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.sidebarText),
      title: Text(label, style: const TextStyle(color: AppColors.sidebarText)),
      onTap: () {
        Navigator.pop(context);
        context.go(route);
      },
    );
  }
}
