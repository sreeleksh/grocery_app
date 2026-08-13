import '../repository/auth_repo.dart';

class Signup {
  final AuthRepository repository;

  Signup(this.repository);

  Future<void> call({
    required String email,
    required String password,
  }) {
    return repository.signup(
      email: email,
      password: password,
    );
  }
}
