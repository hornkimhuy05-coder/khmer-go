import 'package:go_router/go_router.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/users/presentation/screens/users_screen.dart';
import '../../features/bookings/presentation/screens/bookings_screen.dart';
import '../../features/reports/presentation/screens/reports_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';

// TODO: Implement - Admin routing configuration
class AppRoutes {
  AppRoutes._();

  static const String dashboard = '/';
  static const String users = '/users';
  static const String bookings = '/bookings';
  static const String reports = '/reports';
  static const String settings = '/settings';

  static final GoRouter router = GoRouter(
    initialLocation: dashboard,
    routes: [
      GoRoute(
          path: dashboard,
          builder: (context, state) => const DashboardScreen()),
      GoRoute(path: users, builder: (context, state) => const UsersScreen()),
      GoRoute(
          path: bookings,
          builder: (context, state) => const BookingsScreen()),
      GoRoute(
          path: reports, builder: (context, state) => const ReportsScreen()),
      GoRoute(
          path: settings,
          builder: (context, state) => const SettingsScreen()),
    ],
  );
}
