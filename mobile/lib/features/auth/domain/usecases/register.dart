import '../entities/user.dart';
import '../repositories/auth_repository.dart';

// TODO: Implement - Register use case
class RegisterUseCase {
  final AuthRepository repository;

  const RegisterUseCase(this.repository);

  Future<User> call(String name, String email, String password) {
    return repository.register(name, email, password);
  }
}
