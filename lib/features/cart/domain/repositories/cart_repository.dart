import 'package:assignment/features/cart/domain/entities/cart_item.dart';

abstract interface class CartRepository {
  List<CartItem> load();
  Future<void> save(List<CartItem> items);
}
