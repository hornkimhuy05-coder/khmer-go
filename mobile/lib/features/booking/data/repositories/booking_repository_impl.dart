import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_remote_datasource.dart';

// TODO: Implement - Booking repository implementation
class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource remoteDataSource;

  BookingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Booking>> getBookings() {
    return remoteDataSource.getBookings();
  }

  @override
  Future<Booking> createBooking(Map<String, dynamic> data) {
    return remoteDataSource.createBooking(data);
  }
}
