// TODO: Implement - Define all API endpoint paths
class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'http://localhost:3000/api';

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';

  // Users
  static const String users = '/users';
  static String userById(int id) => '/users/$id';

  // Bookings
  static const String bookings = '/bookings';
  static String bookingById(int id) => '/bookings/$id';

  // Destinations
  static const String destinations = '/destinations';
  static String destinationById(int id) => '/destinations/$id';
}
