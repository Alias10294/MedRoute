import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medroute/core/design/design.dart';

void main() {
  double contrast(Color a, Color b) {
    final x = a.computeLuminance();
    final y = b.computeLuminance();
    return x > y ? (x + .05) / (y + .05) : (y + .05) / (x + .05);
  }

  for (final (name, theme) in [('light', AppTheme.light), ('dark', AppTheme.dark)]) {
    test('$name theme semantic foreground contrast', () {
      final c = theme.colorScheme;
      final s = theme.extension<SemanticColors>()!;
      for (final (role, bg, fg) in [
        ('primary', c.primary, c.onPrimary),
        ('primaryContainer', c.primaryContainer, c.onPrimaryContainer),
        ('secondary', c.secondary, c.onSecondary),
        ('secondaryContainer', c.secondaryContainer, c.onSecondaryContainer),
        ('surface', c.surface, c.onSurface),
        ('surfaceVariant', c.surface, c.onSurfaceVariant),
        ('error', c.error, c.onError),
        ('errorContainer', c.errorContainer, c.onErrorContainer),
        ('urgent', s.urgent, s.onUrgent),
        ('success', s.success, s.onSuccess),
        ('warning', s.warning, s.onWarning),
        ('info', s.info, s.onInfo),
        ('offline', s.offline, s.onOffline),
      ]) {
        expect(contrast(bg, fg), greaterThanOrEqualTo(4.5), reason: role);
      }
    });
  }
}
