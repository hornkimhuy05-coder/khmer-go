import '../entities/user.dart';
import '../repositories/auth_repository.dart';

// TODO: Implement - Login use case
class LoginUseCase {
  final AuthRepository repository;

  const LoginUseCase(this.repository);

  Future<User> call(String email, String password) {
    return repository.login(email, password);
  }
}
