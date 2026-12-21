import '../entities/product.dart';

abstract interface class ProductRepository {
  Future<List<Product>> getProducts({
    required int skip,
    String? category,
    String? query,
  });
  Future<List<String>> getCategories();
  Future<Product> getProduct(int id);
}
