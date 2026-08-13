import '../../domain/entity/product.dart';
import '../../domain/repository/product_repo.dart';
import '../datasources/product_local_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource dataSource;

  ProductRepositoryImpl(this.dataSource);

  @override
  Future<List<Product>> getProducts() {
    return dataSource.getProducts();
  }
}
