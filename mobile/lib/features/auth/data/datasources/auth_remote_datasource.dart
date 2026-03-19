import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/user_model.dart';

// TODO: Implement - Remote data source for auth operations
abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String name, String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<UserModel> login(String email, String password) async {
    // TODO: Implement
    final response = await apiClient.post(ApiEndpoints.login, {
      'email': email,
      'password': password,
    });
    return UserModel.fromJson(response['user']);
  }

  @override
  Future<UserModel> register(String name, String email, String password) async {
    // TODO: Implement
    final response = await apiClient.post(ApiEndpoints.register, {
      'name': name,
      'email': email,
      'password': password,
    });
    return UserModel.fromJson(response['user']);
  }
}
