import '../repository/auth_repo.dart';

class Login {
  final AuthRepository repository;

  Login(this.repository);

  Future<bool> call({
    required String email,
    required String password,
  }) {
    return repository.login(
      email: email,
      password: password,
    );
  }
}
