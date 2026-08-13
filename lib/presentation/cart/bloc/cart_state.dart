import 'package:equatable/equatable.dart';

import '../../../domain/entity/product.dart';

class CartState extends Equatable {
  final List<Product> products;
  final Map<int, int> quantities;
  final bool loading;

  const CartState({
    this.products = const [],
    this.quantities = const {},
    this.loading = false,
  });

  int get totalItems {
    return quantities.values.fold(
      0,
      (sum, quantity) => sum + quantity,
    );
  }

  double get totalAmount {
    double total = 0;

    for (final product in products) {
      final quantity = quantities[product.id] ?? 0;

      total += product.price * quantity;
    }

    return total;
  }

  int quantityFor(int productId) {
    return quantities[productId] ?? 0;
  }

  CartState copyWith({
    List<Product>? products,
    Map<int, int>? quantities,
    bool? loading,
  }) {
    return CartState(
      products: products ?? this.products,
      quantities: quantities ?? this.quantities,
      loading: loading ?? this.loading,
    );
  }

  @override
  List<Object?> get props => [
        products,
        quantities,
        loading,
      ];
}
