import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 🎨 COLOR PALETTE
  static const Color primary = Color(0xFFFDEEF5); // Soft Blush Pink
  static const Color accent = Color(0xFFE83D8F); // Vibrant Rose
  static const Color accentLight = Color(0xFFFF9E6D); // Soft Peach
  static const Color textDark = Color(0xFF4B3F52); // Deep Plum
  static const Color textLight = Color(0xFF8D8093); // Muted Lilac
  static const Color background = Color(0xFFFCF8FA); // Off-white with pink tint
  static const Color white = Colors.white;
  static const Color success = Color(0xFF4CAF50);

  // ✨ GRADIENTS
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [accent, accentLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ADDED: Pre-defined gradients for feature cards
  static final List<Gradient> featureCardGradients = [
    const LinearGradient(
        colors: [Color(0xFFFEC9DE), Color(0xFFD4A5B8)]), // Rose Quartz
    const LinearGradient(
        colors: [Color(0xFFE6D6FE), Color(0xFFD1BDE2)]), // Lavender
    const LinearGradient(
        colors: [Color(0xFFFDECC9), Color(0xFFF2D1A3)]), // Champagne Gold
    const LinearGradient(
        colors: [Color(0xFFC9EAFE), Color(0xFFA5C6E2)]), // Serenity Blue
    const LinearGradient(
        colors: [Color(0xFFC9FEE2), Color(0xFFA3F2C8)]), // Mint Green
    const LinearGradient(
        colors: [Color(0xFFFEDDC9), Color(0xFFE2BFA5)]), // Peach
  ];

  // 📖 TEXT STYLES (No changes here, but kept for context)
  static final TextTheme textTheme = TextTheme(
    displayLarge: GoogleFonts.playfairDisplay(
        fontSize: 32, fontWeight: FontWeight.bold, color: textDark),
    displayMedium: GoogleFonts.playfairDisplay(
        fontSize: 26, fontWeight: FontWeight.w700, color: white),
    headlineSmall: GoogleFonts.playfairDisplay(
        fontSize: 18, fontWeight: FontWeight.w700, color: textDark),
    titleLarge: GoogleFonts.poppins(
        fontSize: 16, fontWeight: FontWeight.w600, color: textDark),
    bodyLarge: GoogleFonts.poppins(
        fontSize: 14, color: textDark, fontWeight: FontWeight.w500),
    bodyMedium: GoogleFonts.poppins(fontSize: 14, color: textLight),
    bodySmall: GoogleFonts.poppins(fontSize: 12, color: textLight),
    labelSmall: GoogleFonts.poppins(
        fontSize: 11,
        color: accent,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5),
  );

  // 🖼️ DECORATIONS
  static final BoxDecoration cardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(20.0),
    boxShadow: [
      BoxShadow(
        color: accent.withOpacity(0.08),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );

  //  ThemeData
  static ThemeData get weddingTheme {
    return ThemeData(
      primaryColor: primary,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        primary: accent,
        secondary: accentLight,
        background: background,
        surface: white,
        onPrimary: white,
        onSurface: textDark,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: white, size: 24),
        titleTextStyle: textTheme.displayMedium?.copyWith(fontSize: 22),
      ),
      // FIXED: Added the missing ElevatedButtonThemeData
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          backgroundColor: AppTheme.accent,
          foregroundColor: AppTheme.white, // This sets the text color globally
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: textTheme.titleLarge
              ?.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: white,
        selectedItemColor: accent,
        unselectedItemColor: textLight,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle:
            GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold),
        unselectedLabelStyle: GoogleFonts.poppins(fontSize: 10),
        elevation: 10,
      ),
      iconTheme: const IconThemeData(
        color: accent,
        size: 24.0,
      ),
      dividerTheme: DividerThemeData(
        color: textLight.withOpacity(0.2),
        thickness: 1,
      ),
    );
  }
}
