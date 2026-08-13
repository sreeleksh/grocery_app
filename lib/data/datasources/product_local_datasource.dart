import 'dart:convert';

import 'package:flutter/services.dart';

import '../../core/constants/app_constants.dart';
import '../model/product_model.dart';

class ProductLocalDataSource {
  Future<List<ProductModel>> getProducts() async {
    final jsonString = await rootBundle.loadString(
      AppConstants.productsJson,
    );

    final List<dynamic> jsonList = jsonDecode(jsonString);

    return jsonList
        .map(
          (json) => ProductModel.fromJson(
            json as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}
