import '../../domain/entities/booking.dart';

// TODO: Implement - Booking data model with JSON serialization
class BookingModel extends Booking {
  const BookingModel({
    required super.id,
    required super.userId,
    required super.destinationId,
    required super.bookingDate,
    required super.numGuests,
    required super.status,
    required super.totalPrice,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'],
      userId: json['user_id'],
      destinationId: json['destination_id'],
      bookingDate: DateTime.parse(json['booking_date']),
      numGuests: json['num_guests'],
      status: json['status'],
      totalPrice: (json['total_price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'destination_id': destinationId,
      'booking_date': bookingDate.toIso8601String(),
      'num_guests': numGuests,
      'status': status,
      'total_price': totalPrice,
    };
  }
}
