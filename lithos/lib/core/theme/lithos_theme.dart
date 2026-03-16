import 'package:flutter/material.dart';

// LithOS palette — sourced from Color.png
const _amber = Color(0xFFE8B84B);
const _green = Color(0xFF5A9E5C);
const _crimson = Color(0xFFC85A5A);
const _smoke = Color(0xFFEAE7DE);
const _sky = Color(0xFF6AAFCF);

// Nord palette
const _nordBg = Color(0xFF2E3440);
const _nordSurface1 = Color(0xFF3B4252);
const _nordSurface2 = Color(0xFF434C5E);
const _nordAccent1 = Color(0xFF88C0D0);
const _nordAccent2 = Color(0xFF81A1C1);
const _nordGreen = Color(0xFFA3BE8C);
const _nordRed = Color(0xFFBF616A);
const _nordText = Color(0xFFECEFF4);

ThemeData lithosTheme() {
  const bg = Color(0xFF1A1714);
  const surface = Color(0xFF2A2520);
  const card = Color(0xFF332D27);
  const onBg = _smoke;

  final cs = ColorScheme(
    brightness: Brightness.dark,
    primary: _amber,
    onPrimary: const Color(0xFF1A1714),
    secondary: _green,
    onSecondary: Colors.white,
    tertiary: _sky,
    onTertiary: Colors.white,
    error: _crimson,
    onError: Colors.white,
    surface: surface,
    onSurface: onBg,
    surfaceContainerHighest: card,
    outline: const Color(0xFF4A4338),
  );

  return _buildTheme(cs, bg, card);
}

ThemeData nordTheme() {
  final cs = ColorScheme(
    brightness: Brightness.dark,
    primary: _nordAccent1,
    onPrimary: _nordBg,
    secondary: _nordAccent2,
    onSecondary: _nordBg,
    tertiary: _nordGreen,
    onTertiary: _nordBg,
    error: _nordRed,
    onError: _nordText,
    surface: _nordSurface1,
    onSurface: _nordText,
    surfaceContainerHighest: _nordSurface2,
    outline: const Color(0xFF4C566A),
  );

  return _buildTheme(cs, _nordBg, _nordSurface2);
}

ThemeData _buildTheme(ColorScheme cs, Color scaffoldBg, Color cardColor) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: cs,
    // Compact density for small-screen devices (Jelly 2E ~240dp wide)
    visualDensity: VisualDensity.compact,
    scaffoldBackgroundColor: scaffoldBg,
    cardColor: cardColor,
    cardTheme: CardThemeData(
      color: cardColor,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: cs.surfaceContainerHighest,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: cs.primary, width: 2),
      ),
      hintStyle: TextStyle(color: cs.onSurface.withAlpha(100), fontSize: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        minimumSize: const Size(0, 44),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: cs.primary,
        side: BorderSide(color: cs.primary),
        minimumSize: const Size(0, 44),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: cs.primary,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: scaffoldBg,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      toolbarHeight: 48,
      titleTextStyle: TextStyle(
        color: cs.onSurface,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: cs.onSurface, size: 20),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: scaffoldBg,
      selectedItemColor: cs.primary,
      unselectedItemColor: cs.onSurface.withAlpha(120),
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: cs.surfaceContainerHighest,
      labelStyle: TextStyle(color: cs.onSurface, fontSize: 11),
      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 0),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
    dividerTheme: DividerThemeData(
      color: cs.outline.withAlpha(80),
      space: 1,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: cs.surfaceContainerHighest,
      contentTextStyle: TextStyle(color: cs.onSurface, fontSize: 13),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    listTileTheme: const ListTileThemeData(
      dense: true,
      minVerticalPadding: 4,
      contentPadding: EdgeInsets.symmetric(horizontal: 12),
    ),
  );
}
