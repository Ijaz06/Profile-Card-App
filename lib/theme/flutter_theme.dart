import 'package:material_ui/material_ui.dart';

// One place for colours and text sizes. Use Theme.of(context) in widgets instead of hard-coded values.
class AppTheme {
  static const primary = Color(0xFF1CB0F6);
  static const accent = Color(0xFFFFC800);
  static const ink = Color(0xFF111111);
  static const muted = Color(0xFF686868);

  static ThemeData light() {
    final base = ThemeData(useMaterial3: true, colorSchemeSeed: primary, brightness: Brightness.light);
    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        headlineSmall: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: ink),
        titleMedium: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: ink),
        bodyMedium: const TextStyle(fontSize: 14, height: 1.5, color: muted),
      ),
      chipTheme: base.chipTheme.copyWith(shape: const StadiumBorder()),
    );
  }
}

// main.dart:  MaterialApp(theme: AppTheme.light(), home: const ProfileScreen())
