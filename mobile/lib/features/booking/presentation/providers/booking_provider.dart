import 'package:flutter/foundation.dart';
import '../../domain/entities/booking.dart';
import '../../domain/usecases/create_booking.dart';

// TODO: Implement - Booking state management provider
class BookingProvider extends ChangeNotifier {
  final CreateBookingUseCase createBookingUseCase;

  List<Booking> _bookings = [];
  bool _isLoading = false;
  String? _error;

  BookingProvider({required this.createBookingUseCase});

  List<Booking> get bookings => _bookings;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> createBooking(Map<String, dynamic> data) async {
    // TODO: Implement
    _isLoading = true;
    notifyListeners();
    try {
      final booking = await createBookingUseCase(data);
      _bookings.add(booking);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
