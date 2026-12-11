import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Light, dark or follow the device. Kept in memory only (no stored preference yet).
class ThemeModeController extends Notifier<ThemeMode> {
  ThemeModeController([this.initial = ThemeMode.system]);
  final ThemeMode initial;

  @override
  ThemeMode build() => initial;

  void toggle(Brightness current) =>
      state = current == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
}

final themeModeProvider = NotifierProvider<ThemeModeController, ThemeMode>(
  ThemeModeController.new,
);
