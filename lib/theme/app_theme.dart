import 'package:material_ui/material_ui.dart';

/// Official Black + Gold luxury visual identity matching chdigitalmarketing.com.
class AppTheme {
  // Core Canvas & Surfaces
  static const Color bgObsidian = Color(0xFF03030D);
  static const Color bgSurface = Color(0xFF0B0C1A);
  static const Color bgCard = Color(0xFF121426);
  static const Color bgCardElevated = Color(0xFF181B32);

  // Signature CH Digital Gold Spectrum
  static const Color goldBronze = Color(0xFFA87946);
  static const Color goldPrimary = Color(0xFFC9A45C);
  static const Color goldChampagne = Color(0xFFE6D690);
  static const Color goldSubtle = Color(0x28C9A45C);

  // Text & Borders
  static const Color textPrimary = Color(0xFFF6F5F0);
  static const Color textSecondary = Color(0xFFA7A9BE);
  static const Color textMuted = Color(0xFF6E718A);
  static const Color borderGold = Color(0x38C9A45C);
  static const Color borderSubtle = Color(0x18FFFFFF);

  // Semantic Accents
  static const Color emerald = Color(0xFF2ECC71);
  static const Color whatsappGreen = Color(0xFF25D366);
  static const Color skyAccent = Color(0xFF56CCF2);

  static const LinearGradient goldGradient = LinearGradient(
    colors: [goldBronze, goldPrimary, goldChampagne],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF15172B), Color(0xFF0B0C1A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGlowGradient = LinearGradient(
    colors: [Color(0xFF1B1628), Color(0xFF0A0B18), bgObsidian],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static ThemeData buildTheme() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: bgObsidian,
      colorScheme: const ColorScheme.dark(
        primary: goldPrimary,
        onPrimary: Color(0xFF0A0A0F),
        secondary: goldChampagne,
        onSecondary: Color(0xFF0A0A0F),
        surface: bgSurface,
        onSurface: textPrimary,
        outline: borderGold,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
        iconTheme: IconThemeData(color: goldPrimary),
      ),
      cardTheme: CardThemeData(
        color: bgCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: borderGold, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: bgCard,
        hintStyle: const TextStyle(color: textMuted, fontSize: 14),
        labelStyle: const TextStyle(color: textSecondary, fontSize: 13),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: goldPrimary, width: 1.4),
        ),
      ),
      dividerColor: borderSubtle,
      splashColor: goldSubtle,
      highlightColor: const Color(0x14C9A45C),
    );
  }
}
