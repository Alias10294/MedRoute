import 'package:material_ui/material_ui.dart';

abstract final class AppColorScheme {
  static const Color seed = Color(0xFF146B60);

  static final ColorScheme light = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: Brightness.light,

    primary: Color(0xFF146B60),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFC0E9DF),
    onPrimaryContainer: Color(0xFF002D25),

    secondary: Color(0xFF354C49),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD8E5E0),
    onSecondaryContainer: Color(0xFF192F2B),

    tertiary: Color(0xFF426579),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFD1E6F2),
    onTertiaryContainer: Color(0xFF143342),

    error: Color(0xFFC52F3D),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDADB),
    onErrorContainer: Color(0xFF410008),

    surface: Color(0xFFF4F7F6),
    onSurface: Color(0xFF192522),
    onSurfaceVariant: Color(0xFF465650),

    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFEDF2EF),
    surfaceContainer: Color(0xFFE5ECE9),
    surfaceContainerHigh: Color(0xFFDDE5E1),
    surfaceContainerHighest: Color(0xFFD4DFDA),

    outline: Color(0xFF778780),
    outlineVariant: Color(0xFFC2CDC7),
  );

  static final ColorScheme dark = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: Brightness.dark,

    primary: Color(0xFF219B85),
    onPrimary: Color(0xFF081B17),
    primaryContainer: Color(0xFF146B60),
    onPrimaryContainer: Color(0xFFFFFFFF),

    secondary: Color(0xFFD4D4D4),
    onSecondary: Color(0xFF292929),
    secondaryContainer: Color(0xFF383838),
    onSecondaryContainer: Color(0xFFF2F2F2),

    tertiary: Color(0xFFA4CDE2),
    onTertiary: Color(0xFF153543),
    tertiaryContainer: Color(0xFF2B4D60),
    onTertiaryContainer: Color(0xFFD1E6F2),

    error: Color(0xFFEF535B),
    onError: Color(0xFF20080A),
    errorContainer: Color(0xFF93001D),
    onErrorContainer: Color(0xFFFFDADB),

    surface: Color(0xFF141414),
    onSurface: Color(0xFFFFFFFF),
    onSurfaceVariant: Color(0xFFC4C4C4),

    surfaceContainerLowest: Color(0xFF0D0D0D),
    surfaceContainerLow: Color(0xFF1B1B1B),
    surfaceContainer: Color(0xFF232323),
    surfaceContainerHigh: Color(0xFF2D2D2D),
    surfaceContainerHighest: Color(0xFF383838),

    surfaceDim: Color(0xFF141414),
    surfaceBright: Color(0xFF3B3B3B),
    surfaceTint: Color(0x00000000),

    inverseSurface: Color(0xFFF4F4F4),
    onInverseSurface: Color(0xFF242424),
    inversePrimary: seed,

    outline: Color(0xFF919191),
    outlineVariant: Color(0xFF454545),
  );
}