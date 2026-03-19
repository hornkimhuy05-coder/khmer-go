import '../entities/user.dart';

// TODO: Implement - Auth repository contract
abstract class AuthRepository {
  Future<User> login(String email, String password);
  Future<User> register(String name, String email, String password);
}
