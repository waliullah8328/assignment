import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/cart/presentation/cubit/cart_cubit.dart';

class CartActionButton extends StatelessWidget {
  const CartActionButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, cart) => Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Tooltip(
          message: 'Shopping cart',
          child: Material(
            color: colors.surfaceContainerHighest,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onPressed,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Center(
                  child: Badge(
                    isLabelVisible: cart.itemCount > 0,
                    backgroundColor: colors.primary,
                    textColor: colors.onPrimary,
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    offset: const Offset(5, -5),
                    label: Text(
                      cart.itemCount > 99 ? '99+' : '${cart.itemCount}',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    child: Icon(
                      Icons.shopping_bag_rounded,
                      size: 21,
                      color: colors.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
