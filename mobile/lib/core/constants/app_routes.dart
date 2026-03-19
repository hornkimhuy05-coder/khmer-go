import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/booking/presentation/screens/booking_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/explore/presentation/screens/explore_screen.dart';

// TODO: Implement - Configure app navigation routes
class AppRoutes {
  AppRoutes._();

  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String booking = '/booking';
  static const String profile = '/profile';

  static final GoRouter router = GoRouter(
    initialLocation: login,
    routes: [
      GoRoute(path: login, builder: (context, state) => const LoginScreen()),
      GoRoute(path: register, builder: (context, state) => const RegisterScreen()),
      GoRoute(path: home, builder: (context, state) => const HomeScreen()),
      GoRoute(path: explore, builder: (context, state) => const ExploreScreen()),
      GoRoute(path: booking, builder: (context, state) => const BookingScreen()),
      GoRoute(path: profile, builder: (context, state) => const ProfileScreen()),
    ],
  );
}
