import '../entities/booking.dart';

// TODO: Implement - Booking repository contract
abstract class BookingRepository {
  Future<List<Booking>> getBookings();
  Future<Booking> createBooking(Map<String, dynamic> data);
}
