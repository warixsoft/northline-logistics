import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
const yellow = Color(0xFFF5C400);
const black = Color(0xFF111111);
ThemeData northlineTheme() {
  final base = ThemeData(useMaterial3: true, scaffoldBackgroundColor: const Color(0xFFF7F7F4),
    colorScheme: const ColorScheme.light(primary: yellow, onPrimary: black, surface: Color(0xFFF7F7F4), onSurface: black));
  return base.copyWith(textTheme: GoogleFonts.barlowCondensedTextTheme(base.textTheme),
    appBarTheme: const AppBarTheme(backgroundColor: yellow, foregroundColor: black, elevation: 0));
}
