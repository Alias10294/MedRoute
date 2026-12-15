import 'package:material_ui/material_ui.dart';

import '../theme/semantic_colors.dart';

/// Visual semantics only. Features map their own domain states to these tones.
enum StatusTone { neutral, info, success, warning, urgent, offline, error }

extension StatusToneStyle on StatusTone {
  (Color, Color) colorsOf(BuildContext context) {
    final s = context.semanticColors;
    final c = context.colors;
    return switch (this) {
      StatusTone.neutral => (c.surfaceContainerHighest, c.onSurface),
      StatusTone.info => (s.info, s.onInfo),
      StatusTone.success => (s.success, s.onSuccess),
      StatusTone.warning => (s.warning, s.onWarning),
      StatusTone.urgent => (s.urgent, s.onUrgent),
      StatusTone.offline => (s.offline, s.onOffline),
      StatusTone.error => (c.error, c.onError),
    };
  }

  IconData get icon => switch (this) {
    StatusTone.neutral => Icons.schedule,
    StatusTone.info => Icons.info_outline,
    StatusTone.success => Icons.check_circle_outline,
    StatusTone.warning => Icons.warning_amber_rounded,
    StatusTone.urgent => Icons.priority_high,
    StatusTone.offline => Icons.wifi_off,
    StatusTone.error => Icons.error_outline,
  };
}
