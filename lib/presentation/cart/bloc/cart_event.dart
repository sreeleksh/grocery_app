import 'package:equatable/equatable.dart';

import '../../../domain/entity/product.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class InitializeCart extends CartEvent {
  final List<Product> products;

  const InitializeCart(this.products);

  @override
  List<Object?> get props => [
        products,
      ];
}

class AddToCart extends CartEvent {
  final int productId;

  const AddToCart(this.productId);

  @override
  List<Object?> get props => [
        productId,
      ];
}

class IncreaseQuantity extends CartEvent {
  final int productId;

  const IncreaseQuantity(this.productId);

  @override
  List<Object?> get props => [
        productId,
      ];
}

class DecreaseQuantity extends CartEvent {
  final int productId;

  const DecreaseQuantity(this.productId);

  @override
  List<Object?> get props => [
        productId,
      ];
}

class ClearCart extends CartEvent {
  const ClearCart();
}
