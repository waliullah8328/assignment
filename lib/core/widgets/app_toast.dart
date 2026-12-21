import 'package:flutter/material.dart';

abstract final class AppToast {
  static void show(
    BuildContext context, {
    required String message,
    IconData icon = Icons.check_circle_rounded,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    final colors = Theme.of(context).colorScheme;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: colors.inverseSurface,
          elevation: 8,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          content: Row(
            children: [
              Icon(icon, color: colors.primary, size: 21),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: colors.onInverseSurface,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: .1,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
