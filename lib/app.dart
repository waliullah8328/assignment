import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';
import 'features/products/domain/repositories/product_repository.dart';
import 'features/products/domain/usecases/get_products.dart';
import 'features/products/presentation/cubit/products_cubit.dart';
import 'features/shop/presentation/screens/shop_screen.dart';

class App extends StatelessWidget {
  const App({
    super.key,
    required this.productRepository,
    required this.cartRepository,
    required this.preferences,
  });

  final ProductRepository productRepository;
  final CartRepositoryImpl cartRepository;
  final SharedPreferences preferences;

  @override
  Widget build(BuildContext context) => MultiRepositoryProvider(
    providers: [
      RepositoryProvider<ProductRepository>.value(value: productRepository),
      RepositoryProvider<GetProducts>(
        create: (_) => GetProducts(productRepository),
      ),
    ],
    child: MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit(preferences)),
        BlocProvider(create: (_) => CartCubit(cartRepository)),
        BlocProvider(
          create: (_) => ProductsCubit(productRepository)..loadInitial(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) => MaterialApp(
          title: 'Good Goods',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          home: const ShopScreen(),
        ),
      ),
    ),
  );
}
