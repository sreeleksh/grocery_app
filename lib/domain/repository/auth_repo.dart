abstract class AuthRepository {
  Future<void> signup({
    required String email,
    required String password,
  });

  Future<bool> login({
    required String email,
    required String password,
  });

  Future<bool> isLoggedIn();

  Future<void> logout();
}
