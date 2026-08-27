import 'package:devthing/common/service/shared_preferences_service.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_provider.g.dart';

@Riverpod(keepAlive: true)
class Theme extends _$Theme {
  @override
  ThemeMode build() {
    return _getInitialTheme();
  }

  static ThemeMode _getInitialTheme() {
    final mode = SharedPreferencesService.getThemeMode();

    switch (mode) {
      case 'light':
        return ThemeMode.light;

      case 'dark':
        return ThemeMode.dark;

      default:
        return ThemeMode.system;
    }
  }

  Future<void> changeTheme(ThemeMode mode) async {
    state = mode;

    await SharedPreferencesService.setThemeMode(mode.name);
  }

  Future<void> toggleTheme() async {
    final newMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

    state = newMode;

    await SharedPreferencesService.setThemeMode(newMode.name);
  }
}