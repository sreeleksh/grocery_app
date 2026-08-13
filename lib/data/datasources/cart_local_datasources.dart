import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';

class CartLocalDataSource {
  final SharedPreferencesAsync preferences;

  CartLocalDataSource(this.preferences);

  Future<Map<int, int>> getCart() async {
    final json = await preferences.getString(
      AppConstants.cartKey,
    );

    if (json == null || json.isEmpty) {
      return {};
    }

    final Map<String, dynamic> decoded = jsonDecode(json);

    return decoded.map(
      (key, value) {
        return MapEntry(
          int.parse(key),
          value as int,
        );
      },
    );
  }

  Future<void> saveCart(
    Map<int, int> cart,
  ) async {
    final data = cart.map(
      (key, value) => MapEntry(
        key.toString(),
        value,
      ),
    );

    await preferences.setString(
      AppConstants.cartKey,
      jsonEncode(data),
    );
  }

  Future<void> clearCart() async {
    await preferences.remove(
      AppConstants.cartKey,
    );
  }
}
