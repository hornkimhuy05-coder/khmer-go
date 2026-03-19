// TODO: Implement - Admin API endpoint paths
class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'http://localhost:3000/api';

  // Admin
  static const String dashboardStats = '/admin/dashboard';
  static const String adminUsers = '/admin/users';
  static const String adminBookings = '/admin/bookings';

  // Users
  static const String users = '/users';
  static String userById(int id) => '/users/$id';

  // Bookings
  static const String bookings = '/bookings';
}
