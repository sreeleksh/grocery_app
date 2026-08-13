import '../repository/auth_repo.dart';

class CheckLoginStatus {
  final AuthRepository repository;

  CheckLoginStatus(this.repository);

  Future<bool> call() {
    return repository.isLoggedIn();
  }
}
