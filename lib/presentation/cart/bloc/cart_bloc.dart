import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/datasources/cart_local_datasources.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartLocalDataSource localDataSource;

  CartBloc({
    required this.localDataSource,
  }) : super(const CartState()) {
    on<InitializeCart>(_onInitializeCart);
    on<AddToCart>(_onAddToCart);
    on<IncreaseQuantity>(_onIncreaseQuantity);
    on<DecreaseQuantity>(_onDecreaseQuantity);
    on<ClearCart>(_onClearCart);
  }

  Future<void> _onInitializeCart(
    InitializeCart event,
    Emitter<CartState> emit,
  ) async {
    emit(
      state.copyWith(
        loading: true,
        products: event.products,
      ),
    );

    final savedCart = await localDataSource.getCart();

    final validCart = <int, int>{};

    for (final product in event.products) {
      final savedQuantity = savedCart[product.id] ?? 0;

      if (savedQuantity > 0) {
        validCart[product.id] =
            savedQuantity > product.quantity ? product.quantity : savedQuantity;
      }
    }

    emit(
      state.copyWith(
        loading: false,
        products: event.products,
        quantities: validCart,
      ),
    );
  }

  Future<void> _onAddToCart(
    AddToCart event,
    Emitter<CartState> emit,
  ) async {
    final product = _findProduct(
      event.productId,
    );

    if (product == null) return;

    final updated = Map<int, int>.from(
      state.quantities,
    );

    final current = updated[event.productId] ?? 0;

    if (current < product.quantity) {
      updated[event.productId] = current + 1;
    }

    await localDataSource.saveCart(updated);

    emit(
      state.copyWith(
        quantities: updated,
      ),
    );
  }

  Future<void> _onIncreaseQuantity(
    IncreaseQuantity event,
    Emitter<CartState> emit,
  ) async {
    await _onAddToCart(
      AddToCart(event.productId),
      emit,
    );
  }

  Future<void> _onDecreaseQuantity(
    DecreaseQuantity event,
    Emitter<CartState> emit,
  ) async {
    final updated = Map<int, int>.from(
      state.quantities,
    );

    final current = updated[event.productId] ?? 0;

    if (current <= 1) {
      updated.remove(event.productId);
    } else {
      updated[event.productId] = current - 1;
    }

    await localDataSource.saveCart(updated);

    emit(
      state.copyWith(
        quantities: updated,
      ),
    );
  }

  Future<void> _onClearCart(
    ClearCart event,
    Emitter<CartState> emit,
  ) async {
    await localDataSource.clearCart();

    emit(
      state.copyWith(
        quantities: {},
      ),
    );
  }

  dynamic _findProduct(int id) {
    for (final product in state.products) {
      if (product.id == id) {
        return product;
      }
    }

    return null;
  }
}
