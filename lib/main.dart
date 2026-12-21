import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/products/data/datasources/product_remote_data_source.dart';
import 'features/products/data/repositories/product_repository_impl.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final productRepository = ProductRepositoryImpl(
    ProductRemoteDataSource(http.Client()),
  );
  final cartRepository = CartRepositoryImpl(preferences);
  runApp(
    App(
      productRepository: productRepository,
      cartRepository: cartRepository,
      preferences: preferences,
    ),
  );
}
