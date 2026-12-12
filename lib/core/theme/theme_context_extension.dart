import 'package:flutter/material.dart';

/// Convenient extensions on [BuildContext] for clean access to [ThemeData],
/// [ColorScheme], and [TextTheme].
extension ThemeContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;
}
