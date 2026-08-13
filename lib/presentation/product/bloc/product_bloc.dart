import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usescases/productUsecase.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProducts getProducts;

  ProductBloc({
    required this.getProducts,
  }) : super(const ProductState()) {
    on<LoadProducts>(_onLoadProducts);
    on<SearchProducts>(_onSearchProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ProductStatus.loading,
      ),
    );

    try {
      final products = await getProducts();

      final availableProducts = products
          .where(
            (product) => product.quantity > 0,
          )
          .toList();

      emit(
        state.copyWith(
          status: ProductStatus.success,
          products: products,
          filteredProducts: availableProducts,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: 'Unable to load products',
        ),
      );
    }
  }

  void _onSearchProducts(
    SearchProducts event,
    Emitter<ProductState> emit,
  ) {
    final query = event.query.trim().toLowerCase();

    final filtered = state.products.where(
      (product) {
        final available = product.quantity > 0;

        final matches = product.name.toLowerCase().contains(
              query,
            );

        return available && matches;
      },
    ).toList();

    emit(
      state.copyWith(
        filteredProducts: filtered,
        searchQuery: event.query,
      ),
    );
  }
}
