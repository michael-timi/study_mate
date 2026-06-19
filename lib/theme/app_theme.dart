import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      // Brightness
      brightness: Brightness.light,

      // Color Scheme
      colorScheme: ColorScheme.light(
        primary: Colors.blue.shade800, // Primary color
        secondary: Colors.blue.shade600, // Background color
        surface: Colors.white, // Surface color (e.g., cards, dialogs)
        onPrimary: Colors.white, // Text color on primary color
        onSecondary: Colors.white, // Text color on background color
        onSurface: Colors.black, // Text color on surface color
      ),

      // Text Theme
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge:
            GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.bold),
        displayMedium:
            GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.bold),
        displaySmall:
            GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.bold),
        headlineMedium:
            GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold),
        headlineSmall:
            GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold),
        titleLarge:
            GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
        bodyLarge: GoogleFonts.inter(fontSize: 16),
        bodyMedium: GoogleFonts.inter(fontSize: 14),
        bodySmall: GoogleFonts.inter(fontSize: 12),
      ),

      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.blue.shade800, // App bar background color
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        iconTheme: IconThemeData(color: Colors.white), // App bar icons color
      ),

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade800, // Button background color
          foregroundColor: Colors.white, // Button text color
          textStyle:
              GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        hintStyle: GoogleFonts.inter(color: Colors.grey.shade600),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
