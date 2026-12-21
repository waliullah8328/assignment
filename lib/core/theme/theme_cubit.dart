import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this.preferences)
    : super(
        preferences.getBool(_darkModeKey) == true
            ? ThemeMode.dark
            : ThemeMode.light,
      );

  static const _darkModeKey = 'good_goods_dark_mode';
  final SharedPreferences preferences;

  Future<void> toggle() async {
    final nextMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(nextMode);
    await preferences.setBool(_darkModeKey, nextMode == ThemeMode.dark);
  }
}
