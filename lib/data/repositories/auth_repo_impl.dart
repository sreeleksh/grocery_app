import '../../domain/repository/auth_repo.dart';
import '../datasources/auth_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource dataSource;

  AuthRepositoryImpl(this.dataSource);

  @override
  Future<void> signup({
    required String email,
    required String password,
  }) {
    return dataSource.signup(
      email: email,
      password: password,
    );
  }

  @override
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final result = await dataSource.authenticate(
      email: email,
      password: password,
    );

    if (result) {
      await dataSource.setLoggedIn(true);
    }

    return result;
  }

  @override
  Future<bool> isLoggedIn() {
    return dataSource.isLoggedIn();
  }

  @override
  Future<void> logout() {
    return dataSource.logout();
  }
}
