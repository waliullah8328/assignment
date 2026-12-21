import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../../products/domain/entities/product.dart';

class CartState {
  const CartState(this.items);
  final List<CartItem> items;
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal => items.fold(0, (sum, item) => sum + item.lineTotal);
}

class CartCubit extends Cubit<CartState> {
  CartCubit(this.repository) : super(CartState(repository.load()));
  final CartRepository repository;

  void add(Product product) {
    final items = [...state.items];
    final index = items.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      items.add(CartItem(product: product, quantity: 1));
    } else {
      items[index] = items[index].copyWith(quantity: items[index].quantity + 1);
    }
    _emitAndSave(items);
  }

  void increment(int id) {
    final items = state.items
        .map(
          (item) => item.product.id == id
              ? item.copyWith(quantity: item.quantity + 1)
              : item,
        )
        .toList();
    _emitAndSave(items);
  }

  void decrement(int id) {
    final items = state.items
        .map(
          (item) => item.product.id == id
              ? item.copyWith(quantity: item.quantity - 1)
              : item,
        )
        .where((item) => item.quantity > 0)
        .toList();
    _emitAndSave(items);
  }

  void remove(int id) =>
      _emitAndSave(state.items.where((item) => item.product.id != id).toList());
  void clear() => _emitAndSave(const []);

  void _emitAndSave(List<CartItem> items) {
    emit(CartState(List.unmodifiable(items)));
    repository.save(items);
  }
}
