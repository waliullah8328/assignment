import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this.repository) : super(const ProductsState());
  final ProductRepository repository;
  Timer? _debounce;
  int _requestVersion = 0;
  static const _pageSize = 10;

  void setSort(ProductSort sort) {
    emit(state.copyWith(sort: sort, products: _sorted(state.products, sort)));
  }

  List<Product> _sorted(List<Product> products, ProductSort sort) {
    final sorted = [...products];
    switch (sort) {
      case ProductSort.priceLowToHigh:
        sorted.sort((a, b) => a.discountedPrice.compareTo(b.discountedPrice));
        break;
      case ProductSort.priceHighToLow:
        sorted.sort((a, b) => b.discountedPrice.compareTo(a.discountedPrice));
        break;
      case ProductSort.ratingHighToLow:
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }
    return sorted;
  }

  Future<void> loadInitial() async {
    emit(
      state.copyWith(
        status: ProductsStatus.loading,
        loadingMore: false,
        error: '',
      ),
    );
    final version = ++_requestVersion;
    try {
      final results = await Future.wait([
        repository.getProducts(
          skip: 0,
          category: state.category,
          query: state.query,
        ),
        repository.getCategories(),
      ]);
      if (isClosed || version != _requestVersion) return;
      final products = (results[0] as List).cast<Product>();
      emit(
        state.copyWith(
          status: ProductsStatus.success,
          products: _sorted(products, state.sort),
          categories: results[1] as List<String>,
          hasMore: products.length == _pageSize,
        ),
      );
    } catch (error) {
      if (!isClosed && version == _requestVersion) {
        emit(
          state.copyWith(
            status: ProductsStatus.failure,
            error: _message(error),
          ),
        );
      }
    }
  }

  Future<void> refresh() async => loadInitial();

  void search(String query) {
    _debounce?.cancel();
    emit(state.copyWith(query: query));
    _debounce = Timer(const Duration(milliseconds: 400), loadInitial);
  }

  Future<void> selectCategory(String category) async {
    _debounce?.cancel();
    emit(state.copyWith(category: category));
    await loadInitial();
  }

  Future<void> loadMore() async {
    if (state.status != ProductsStatus.success ||
        state.loadingMore ||
        !state.hasMore) {
      return;
    }
    emit(state.copyWith(loadingMore: true));
    final version = _requestVersion;
    try {
      final more = await repository.getProducts(
        skip: state.products.length,
        category: state.category,
        query: state.query,
      );
      if (isClosed || version != _requestVersion) return;
      emit(
        state.copyWith(
          products: _sorted([...state.products, ...more], state.sort),
          loadingMore: false,
          hasMore: more.length == _pageSize,
        ),
      );
    } catch (error) {
      if (!isClosed && version == _requestVersion) {
        emit(state.copyWith(loadingMore: false, error: _message(error)));
      }
    }
  }

  String _message(Object error) =>
      error.toString().replaceFirst('Exception: ', '');

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
