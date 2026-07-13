import 'package:flutter/material.dart';

/// Central color palette sampled from the Vision Glasses Figma design.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF0077CE);
  static const Color primaryDark = Color(0xFF005FA3);
  static const Color primaryLight = Color(0xFFB2D3EC);

  static const Color danger = Color(0xFFE74C3C);
  static const Color success = Color(0xFF27AE60);
  static const Color star = Color(0xFFF5A623);

  // Light theme surface colors
  static const Color lightBackground = Color(0xFFF5F5F5);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF1A1A1A);
  static const Color lightTextSecondary = Color(0xFF8A8A8A);
  static const Color lightBorder = Color(0xFFE5E5E5);
  static const Color lightInputFill = Color(0xFFF2F2F2);

  // Dark theme surface colors
  static const Color darkBackground = Color(0xFF121417);
  static const Color darkCard = Color(0xFF1E2126);
  static const Color darkText = Color(0xFFF2F2F2);
  static const Color darkTextSecondary = Color(0xFF9A9EA6);
  static const Color darkBorder = Color(0xFF2A2D33);
  static const Color darkInputFill = Color(0xFF262A30);

  // Frame colors used to render glasses illustrations / product art
  static const List<Color> frameColors = [
    Color(0xFF2B2B2B), // classic black
    Color(0xFFB07A3E), // amber gradient
    Color(0xFFC65B5B), // rose quartz
    Color(0xFF3B6FA0), // titanium blue
    Color(0xFF1F6FEB), // sport active blue
    Color(0xFFCBA135), // golden aviator
  ];
}

/// App-wide spacing scale, used to keep paddings/margins consistent.
class AppSpacing {
  AppSpacing._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

class AppRadius {
  AppRadius._();
  static const double sm = 8;
  static const double md = 14;
  static const double lg = 20;
  static const double pill = 999;
}

class AppTheme {
  AppTheme._();

  static ThemeData get light => _buildTheme(
    brightness: Brightness.light,
    background: AppColors.lightBackground,
    card: AppColors.lightCard,
    text: AppColors.lightText,
    textSecondary: AppColors.lightTextSecondary,
    border: AppColors.lightBorder,
    inputFill: AppColors.lightInputFill,
  );

  static ThemeData get dark => _buildTheme(
    brightness: Brightness.dark,
    background: AppColors.darkBackground,
    card: AppColors.darkCard,
    text: AppColors.darkText,
    textSecondary: AppColors.darkTextSecondary,
    border: AppColors.darkBorder,
    inputFill: AppColors.darkInputFill,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required Color background,
    required Color card,
    required Color text,
    required Color textSecondary,
    required Color border,
    required Color inputFill,
  }) {
    final base = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
      primary: AppColors.primary,
      surface: card,
      error: AppColors.danger,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: base,
      scaffoldBackgroundColor: background,
      fontFamily: 'Roboto',
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
      ),
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: text,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: text,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: text,
        ),
        bodyLarge: TextStyle(fontSize: 15, color: text),
        bodyMedium: TextStyle(fontSize: 13, color: textSecondary),
        labelSmall: TextStyle(fontSize: 12, color: textSecondary),
      ),
      cardColor: card,
      dividerColor: border,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: inputFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(color: textSecondary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          elevation: 0,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: card,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: textSecondary,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      extensions: [
        AppSemanticColors(
          background: background,
          card: card,
          text: text,
          textSecondary: textSecondary,
          border: border,
          inputFill: inputFill,
        ),
      ],
    );
  }
}

/// Theme extension so widgets can read semantic colors that change
/// between light/dark without hardcoding hex values everywhere.
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  final Color background;
  final Color card;
  final Color text;
  final Color textSecondary;
  final Color border;
  final Color inputFill;

  const AppSemanticColors({
    required this.background,
    required this.card,
    required this.text,
    required this.textSecondary,
    required this.border,
    required this.inputFill,
  });

  @override
  AppSemanticColors copyWith({
    Color? background,
    Color? card,
    Color? text,
    Color? textSecondary,
    Color? border,
    Color? inputFill,
  }) {
    return AppSemanticColors(
      background: background ?? this.background,
      card: card ?? this.card,
      text: text ?? this.text,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      inputFill: inputFill ?? this.inputFill,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      text: Color.lerp(text, other.text, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
    );
  }
}

extension AppSemanticColorsX on BuildContext {
  AppSemanticColors get colors =>
      Theme.of(this).extension<AppSemanticColors>()!;
}
