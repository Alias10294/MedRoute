import 'package:material_ui/material_ui.dart';

/// Additional semantic roles that Material ColorScheme does not provide.
/// Use each role with its matching on-role for filled components.
@immutable
class SemanticColors extends ThemeExtension<SemanticColors> {
  const SemanticColors({
    required this.urgent,
    required this.onUrgent,
    required this.success,
    required this.onSuccess,
    required this.warning,
    required this.onWarning,
    required this.info,
    required this.onInfo,
    required this.offline,
    required this.onOffline,
  });

  final Color urgent;
  final Color onUrgent;
  final Color success;
  final Color onSuccess;
  final Color warning;
  final Color onWarning;
  final Color info;
  final Color onInfo;
  final Color offline;
  final Color onOffline;

  static const light = SemanticColors(
    urgent: Color(0xFFCC3A36),
    onUrgent: Color(0xFFFFFFFF),
    success: Color(0xFF237A4D),
    onSuccess: Color(0xFFFFFFFF),
    warning: Color(0xFFE39A2D),
    onWarning: Color(0xFF1C2731),
    info: Color(0xFF1C7F8D),
    onInfo: Color(0xFFFFFFFF),
    offline: Color(0xFF61707D),
    onOffline: Color(0xFFFFFFFF),
  );

  static const dark = SemanticColors(
    urgent: Color(0xFFFFB4AB),
    onUrgent: Color(0xFF690005),
    success: Color(0xFF76D6A0),
    onSuccess: Color(0xFF123B28),
    warning: Color(0xFFF5BB63),
    onWarning: Color(0xFF392600),
    info: Color(0xFF65D1DF),
    onInfo: Color(0xFF102E35),
    offline: Color(0xFFB0BEC9),
    onOffline: Color(0xFF1C2731),
  );

  @override
  SemanticColors copyWith({
    Color? urgent,
    Color? onUrgent,
    Color? success,
    Color? onSuccess,
    Color? warning,
    Color? onWarning,
    Color? info,
    Color? onInfo,
    Color? offline,
    Color? onOffline,
  }) => SemanticColors(
    urgent: urgent ?? this.urgent,
    onUrgent: onUrgent ?? this.onUrgent,
    success: success ?? this.success,
    onSuccess: onSuccess ?? this.onSuccess,
    warning: warning ?? this.warning,
    onWarning: onWarning ?? this.onWarning,
    info: info ?? this.info,
    onInfo: onInfo ?? this.onInfo,
    offline: offline ?? this.offline,
    onOffline: onOffline ?? this.onOffline,
  );

  @override
  SemanticColors lerp(covariant SemanticColors? other, double t) {
    if (other == null) return this;
    return SemanticColors(
      urgent: Color.lerp(urgent, other.urgent, t)!,
      onUrgent: Color.lerp(onUrgent, other.onUrgent, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      info: Color.lerp(info, other.info, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      offline: Color.lerp(offline, other.offline, t)!,
      onOffline: Color.lerp(onOffline, other.onOffline, t)!,
    );
  }
}

/// Access to the active design system, including during theme transitions.
extension DesignContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get typography => Theme.of(this).textTheme;
  SemanticColors get semanticColors =>
      Theme.of(this).extension<SemanticColors>()!;
}
