import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProducts {
  const GetProducts(this.repository);
  final ProductRepository repository;
  Future<List<Product>> call({
    required int skip,
    String? category,
    String? query,
  }) => repository.getProducts(skip: skip, category: category, query: query);
}
