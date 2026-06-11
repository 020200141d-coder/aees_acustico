// ============================================================================
//  lib/core/theme/app_theme.dart
//
//  TEMA VISUAL — AeeS Acústico
//  Soluciones Acústicas, Eléctricas y Electrónicas
//
//  Paleta del logo:
//   · Azul marino   #0D1B2A  → fondo principal
//   · Dorado        #F5A623  → primario / acento
//   · Coral         #E8784A  → secundario
//   · Blanco suave  #E8F4FF  → texto principal
// ============================================================================

import 'package:flutter/material.dart';

class AppTheme {
  // --------------------------------------------------------------------------
  // COLORES DE MARCA
  // --------------------------------------------------------------------------
  static const Color primaryColor   = Color(0xFFF5A623); // dorado del logo
  static const Color secondaryColor = Color(0xFFE8784A); // coral del logo
  static const Color bgDark         = Color(0xFF0D1B2A); // azul marino
  static const Color bgSurface      = Color(0xFF0F2035); // superficie de cards
  static const Color bgCard         = Color(0xFF0B1929); // card interna
  static const Color borderColor    = Color(0xFF1E3550); // bordes sutiles
  static const Color textPrimary    = Color(0xFFE8F4FF); // texto principal
  static const Color textSecondary  = Color(0xFF7A9AB8); // texto secundario
  static const Color successColor   = Color(0xFF5DCA82); // verde disponible
  static const Color warningColor   = Color(0xFFF5A623); // naranja parcial
  static const Color errorColor     = Color(0xFFE06C5D); // rojo no disponible

  // --------------------------------------------------------------------------
  // TEMA OSCURO  (tema principal de AeeS)
  // --------------------------------------------------------------------------
  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgDark,
        colorScheme: const ColorScheme.dark(
          primary:   primaryColor,
          secondary: secondaryColor,
          surface:   bgSurface,
          onPrimary: bgDark,
          onSecondary: Colors.white,
          onSurface: textPrimary,
          error:     errorColor,
        ),

        // App Bar
        appBarTheme: const AppBarTheme(
          backgroundColor:  bgDark,
          foregroundColor:  textPrimary,
          surfaceTintColor: Colors.transparent,
          elevation:        0,
          titleTextStyle: TextStyle(
            color:      textPrimary,
            fontSize:   17,
            fontWeight: FontWeight.w500,
          ),
          iconTheme: IconThemeData(color: primaryColor),
        ),

        // Bottom Navigation
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor:      bgCard,
          selectedItemColor:    primaryColor,
          unselectedItemColor:  textSecondary,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
        ),

        // Botón primario
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: bgDark,
            elevation: 0,
            textStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          ),
        ),

        // Botón outlined
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: textSecondary,
            side: const BorderSide(color: borderColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          ),
        ),

        // Text Button
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: primaryColor,
          ),
        ),

        // Cards
        cardTheme: CardThemeData(
          color:     bgCard,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: borderColor, width: 0.5),
          ),
          margin: const EdgeInsets.symmetric(vertical: 4),
        ),

        // Input / TextField
        inputDecorationTheme: InputDecorationTheme(
          filled:      true,
          fillColor:   bgCard,
          hintStyle:   const TextStyle(color: textSecondary, fontSize: 13),
          labelStyle:  const TextStyle(color: textSecondary, fontSize: 13),
          prefixIconColor: textSecondary,
          suffixIconColor: textSecondary,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: borderColor, width: 0.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: borderColor, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: primaryColor, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: errorColor, width: 1),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),

        // Chips (categorías, filtros)
        chipTheme: ChipThemeData(
          backgroundColor:      bgCard,
          selectedColor:        primaryColor.withOpacity(0.2),
          labelStyle:           const TextStyle(color: textSecondary, fontSize: 12),
          secondaryLabelStyle:  const TextStyle(color: primaryColor, fontSize: 12),
          side: const BorderSide(color: borderColor, width: 0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        ),

        // Navigation Bar (Material 3)
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: bgCard,
          indicatorColor: primaryColor.withOpacity(0.18),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                  color: primaryColor, fontSize: 11, fontWeight: FontWeight.w600);
            }
            return const TextStyle(color: textSecondary, fontSize: 11);
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: primaryColor, size: 24);
            }
            return const IconThemeData(color: textSecondary, size: 22);
          }),
          surfaceTintColor: Colors.transparent,
          elevation: 0,
        ),

        // Divider
        dividerTheme: const DividerThemeData(
          color:     borderColor,
          thickness: 0.5,
          space:     1,
        ),

        // Text styles globales
        textTheme: const TextTheme(
          displayLarge:  TextStyle(color: textPrimary,   fontWeight: FontWeight.w500),
          displayMedium: TextStyle(color: textPrimary,   fontWeight: FontWeight.w500),
          headlineLarge: TextStyle(color: textPrimary,   fontWeight: FontWeight.w500, fontSize: 22),
          headlineMedium:TextStyle(color: textPrimary,   fontWeight: FontWeight.w500, fontSize: 18),
          titleLarge:    TextStyle(color: textPrimary,   fontWeight: FontWeight.w500, fontSize: 16),
          titleMedium:   TextStyle(color: textPrimary,   fontWeight: FontWeight.w500, fontSize: 14),
          bodyLarge:     TextStyle(color: textPrimary,   fontSize: 15),
          bodyMedium:    TextStyle(color: textSecondary, fontSize: 13),
          bodySmall:     TextStyle(color: textSecondary, fontSize: 11),
          labelLarge:    TextStyle(color: primaryColor,  fontWeight: FontWeight.w500, fontSize: 13),
        ),
      );

  // --------------------------------------------------------------------------
  // TEMA CLARO  (opcional — por si el docente lo pide)
  // --------------------------------------------------------------------------
  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: bgDark,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: bgDark,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200),
          ),
        ),
      );
}