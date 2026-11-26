import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

abstract final class Design {
  static const background = Color(0xff1c2025),
      surface = Color(0xff272c32),
      text = Color(0xfff0f0eb),
      muted = Color(0xffaab1ba),
      border = Color(0xff3b424b);
  static const accent = Color(0xff8db7d4),
      arrow = Color(0xffedb64f),
      success = Color(0xff91bca3),
      error = Color(0xffe6a098);
  static const boardDark = Color(0xff4e7092),
      boardLight = Color(0xffeeecd5),
      lastMove = Color(0xff3493c3);
  static ThemeData theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final colors =
        ColorScheme.fromSeed(
          seedColor: accent,
          brightness: brightness,
        ).copyWith(
          primary: dark ? accent : const Color(0xff315f84),
          onPrimary: const Color(0xff182a36),
          surface: dark ? surface : const Color(0xffffffff),
          onSurface: dark ? text : const Color(0xff20252b),
          onSurfaceVariant: dark ? muted : const Color(0xff56616f),
          outlineVariant: dark ? border : const Color(0xffd7dde4),
          error: dark ? error : const Color(0xffa72d28),
        );
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Barlow',
      brightness: brightness,
      colorScheme: colors,
      scaffoldBackgroundColor: dark ? background : const Color(0xfff3f5f7),
      appBarTheme: AppBarTheme(
        backgroundColor: dark ? background : const Color(0xfff3f5f7),
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Barlow',
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: colors.onSurface,
        ),
        systemOverlayStyle: dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),
      dividerTheme: DividerThemeData(
        color: colors.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          textStyle: const TextStyle(
            fontFamily: 'Barlow',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: colors.surface,
        indicatorColor: colors.primary.withValues(alpha: .16),
        labelTextStyle: const WidgetStatePropertyAll(
          TextStyle(
            fontFamily: 'Barlow',
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
      ),
    );
  }
}
