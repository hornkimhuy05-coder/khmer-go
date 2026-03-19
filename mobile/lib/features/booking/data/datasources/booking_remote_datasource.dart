import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/booking_model.dart';

// TODO: Implement - Remote data source for booking operations
abstract class BookingRemoteDataSource {
  Future<List<BookingModel>> getBookings();
  Future<BookingModel> createBooking(Map<String, dynamic> data);
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final ApiClient apiClient;

  BookingRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<BookingModel>> getBookings() async {
    // TODO: Implement
    final response = await apiClient.get(ApiEndpoints.bookings);
    return (response as List)
        .map((json) => BookingModel.fromJson(json))
        .toList();
  }

  @override
  Future<BookingModel> createBooking(Map<String, dynamic> data) async {
    // TODO: Implement
    final response = await apiClient.post(ApiEndpoints.bookings, data);
    return BookingModel.fromJson(response);
  }
}
