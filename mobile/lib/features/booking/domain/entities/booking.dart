// TODO: Implement - Booking entity
class Booking {
  final int id;
  final int userId;
  final int destinationId;
  final DateTime bookingDate;
  final int numGuests;
  final String status;
  final double totalPrice;

  const Booking({
    required this.id,
    required this.userId,
    required this.destinationId,
    required this.bookingDate,
    required this.numGuests,
    required this.status,
    required this.totalPrice,
  });

  bool get isPending => status == 'pending';
  bool get isConfirmed => status == 'confirmed';
  bool get isCancelled => status == 'cancelled';
}
