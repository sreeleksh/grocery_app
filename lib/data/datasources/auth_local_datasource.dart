import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';

class AuthLocalDataSource {
  final SharedPreferencesAsync preferences;

  AuthLocalDataSource(this.preferences);

  Future<void> signup({
    required String email,
    required String password,
  }) async {
    await preferences.setString(
      AppConstants.userEmailKey,
      email,
    );

    await preferences.setString(
      AppConstants.userPasswordKey,
      password,
    );

    await preferences.setBool(
      AppConstants.isLoggedInKey,
      false,
    );
  }

  Future<bool> authenticate({
    required String email,
    required String password,
  }) async {
    final savedEmail = await preferences.getString(
      AppConstants.userEmailKey,
    );

    final savedPassword = await preferences.getString(
      AppConstants.userPasswordKey,
    );

    if (savedEmail == null || savedPassword == null) {
      return false;
    }

    return savedEmail == email && savedPassword == password;
  }

  Future<bool> isLoggedIn() async {
    return await preferences.getBool(
          AppConstants.isLoggedInKey,
        ) ??
        false;
  }

  Future<void> setLoggedIn(bool value) async {
    await preferences.setBool(
      AppConstants.isLoggedInKey,
      value,
    );
  }

  Future<void> logout() async {
    await preferences.setBool(
      AppConstants.isLoggedInKey,
      false,
    );
  }
}
