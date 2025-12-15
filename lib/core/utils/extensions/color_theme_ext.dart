import 'package:flutter/material.dart';

extension ThemeExt on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;

  bool get isDark => theme.brightness == Brightness.dark;

  Color get primary => colors.primary;
  Color get secondary => colors.secondary;
  Color get background => theme.scaffoldBackgroundColor;
  Color get card => theme.cardColor;
  Color get surface => colors.surface;

  Color get textPrimary => isDark ? Colors.white : Colors.black;

  Color get textSecondary => isDark ? Colors.white70 : Colors.black54;

  Color get error => colors.error;
  Color adaptive({required Color light, required Color dark}) {
    return isDark ? dark : light;
  }
}
