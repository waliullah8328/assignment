import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../products/data/models/product_model.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart' as domain;

class CartRepositoryImpl implements domain.CartRepository {
  CartRepositoryImpl(this.preferences);
  final SharedPreferences preferences;
  static const _key = 'shop_cart_v1';

  @override
  List<CartItem> load() {
    final raw = preferences.getString(_key);
    if (raw == null) return const [];
    try {
      final data = jsonDecode(raw) as List<dynamic>;
      return data.map((item) {
        final json = item as Map<String, dynamic>;
        return CartItem(
          product: ProductModel.fromJson(
            json['product'] as Map<String, dynamic>,
          ),
          quantity: (json['quantity'] as num).toInt(),
        );
      }).toList();
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<void> save(List<CartItem> items) async => preferences.setString(
    _key,
    jsonEncode(
      items
          .map(
            (item) => {
              'product': ProductModel.fromEntity(item.product).toJson(),
              'quantity': item.quantity,
            },
          )
          .toList(),
    ),
  );
}
