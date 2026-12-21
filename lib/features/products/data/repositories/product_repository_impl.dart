import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this.remoteDataSource);
  final ProductRemoteDataSource remoteDataSource;

  @override
  Future<List<Product>> getProducts({
    required int skip,
    String? category,
    String? query,
  }) => remoteDataSource.getProducts(
    skip: skip,
    category: category,
    query: query,
  );
  @override
  Future<List<String>> getCategories() => remoteDataSource.getCategories();
  @override
  Future<Product> getProduct(int id) => remoteDataSource.getProduct(id);
}
