import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

// TODO: Implement - Create booking use case
class CreateBookingUseCase {
  final BookingRepository repository;

  const CreateBookingUseCase(this.repository);

  Future<Booking> call(Map<String, dynamic> data) {
    return repository.createBooking(data);
  }
}
