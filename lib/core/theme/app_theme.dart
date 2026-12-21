import 'package:flutter/material.dart';

/// Palette Greenova « Terre & Récolte ».
///
/// Inspirée des champs : vert forêt des haies, vert feuille des cultures,
/// or du blé mûr, terre cuite des sillons labourés et crème du papier kraft.
class GreenovaColors {
  GreenovaColors._();

  // Verts
  static const Color forestDeep = Color(0xFF13261B); // nuit sur les champs
  static const Color forest = Color(0xFF1F3D2B); // haies, couleur principale
  static const Color leaf = Color(0xFF4F7B32); // feuillage
  static const Color sprout = Color(0xFFA3C45A); // jeune pousse
  static const Color sage = Color(0xFFDDE5CC); // fond vert pâle

  // Récolte & terre
  static const Color wheat = Color(0xFFDDA23A); // blé mûr (accent)
  static const Color wheatLight = Color(0xFFF4DFA8);
  static const Color terracotta = Color(0xFFB85A2B); // sol labouré
  static const Color soil = Color(0xFF6A4A2F); // terre
  static const Color water = Color(0xFF3C8DA6); // irrigation

  // Neutres chauds
  static const Color cream = Color(0xFFF6F0E3); // fond de l'app
  static const Color parchment = Color(0xFFEDE3CD);
  static const Color card = Color(0xFFFFFCF5);
  static const Color line = Color(0xFFE2D6BC);
  static const Color ink = Color(0xFF1E261C); // texte
  static const Color inkMuted = Color(0xFF6F6A5A);
  static const Color danger = Color(0xFFB3261E);
}

class AppTheme {
  AppTheme._();

  /// Police des titres (look « carnet de ferme »), embarquée dans l'app :
  /// identique sur tous les téléphones, sans Internet.
  static const String displayFont = 'DMSerifDisplay';

  static TextStyle display(double size, {Color color = GreenovaColors.ink}) =>
      TextStyle(
        fontFamily: displayFont,
        fontSize: size,
        fontWeight: FontWeight.w400,
        color: color,
        height: 1.15,
        letterSpacing: 0.2,
      );

  static const TextStyle overline = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.4,
    color: GreenovaColors.inkMuted,
  );

  static ThemeData get lightTheme {
    final scheme = ColorScheme.fromSeed(
      seedColor: GreenovaColors.forest,
    ).copyWith(
      primary: GreenovaColors.forest,
      onPrimary: Colors.white,
      secondary: GreenovaColors.wheat,
      onSecondary: GreenovaColors.forestDeep,
      tertiary: GreenovaColors.terracotta,
      surface: GreenovaColors.card,
      onSurface: GreenovaColors.ink,
      error: GreenovaColors.danger,
      outline: GreenovaColors.line,
    );

    final radius = BorderRadius.circular(14);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: GreenovaColors.cream,
      fontFamily: 'Roboto',
      splashFactory: InkRipple.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: GreenovaColors.cream,
        foregroundColor: GreenovaColors.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: displayFont,
          fontSize: 22,
          fontWeight: FontWeight.w400,
          color: GreenovaColors.ink,
        ),
      ),
      cardTheme: CardThemeData(
        color: GreenovaColors.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: GreenovaColors.line),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: GreenovaColors.forest,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: GreenovaColors.forest,
          minimumSize: const Size.fromHeight(50),
          side: const BorderSide(color: GreenovaColors.line, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: GreenovaColors.leaf),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: GreenovaColors.card,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        labelStyle: const TextStyle(color: GreenovaColors.inkMuted),
        prefixIconColor: GreenovaColors.leaf,
        border: OutlineInputBorder(
          borderRadius: radius,
          borderSide: const BorderSide(color: GreenovaColors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: const BorderSide(color: GreenovaColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: const BorderSide(color: GreenovaColors.leaf, width: 2),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: GreenovaColors.card,
        surfaceTintColor: Colors.transparent,
        indicatorColor: GreenovaColors.wheatLight,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? GreenovaColors.forest
                : GreenovaColors.inkMuted,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? GreenovaColors.forest
                : GreenovaColors.inkMuted,
          ),
        ),
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: GreenovaColors.cream,
        surfaceTintColor: Colors.transparent,
      ),
      listTileTheme: const ListTileThemeData(
        iconColor: GreenovaColors.leaf,
        textColor: GreenovaColors.ink,
      ),
      dividerTheme: const DividerThemeData(color: GreenovaColors.line),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Colors.white : null,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? GreenovaColors.leaf : null,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: GreenovaColors.forest,
        contentTextStyle: const TextStyle(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: GreenovaColors.wheat,
      ),
    );
  }
}
