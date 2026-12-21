import '../../domain/entities/product.dart';

enum ProductsStatus { initial, loading, success, failure }

class ProductsState {
  const ProductsState({
    this.status = ProductsStatus.initial,
    this.products = const [],
    this.categories = const [],
    this.category = 'all',
    this.query = '',
    this.hasMore = true,
    this.loadingMore = false,
    this.error = '',
  });

  final ProductsStatus status;
  final List<Product> products;
  final List<String> categories;
  final String category;
  final String query;
  final bool hasMore;
  final bool loadingMore;
  final String error;

  ProductsState copyWith({
    ProductsStatus? status,
    List<Product>? products,
    List<String>? categories,
    String? category,
    String? query,
    bool? hasMore,
    bool? loadingMore,
    String? error,
  }) => ProductsState(
    status: status ?? this.status,
    products: products ?? this.products,
    categories: categories ?? this.categories,
    category: category ?? this.category,
    query: query ?? this.query,
    hasMore: hasMore ?? this.hasMore,
    loadingMore: loadingMore ?? this.loadingMore,
    error: error ?? this.error,
  );
}
