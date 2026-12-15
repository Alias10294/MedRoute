import 'package:material_ui/material_ui.dart';

import '../tokens/app_radius.dart';
import '../tokens/app_spacing.dart';
import 'status_tone.dart';

/// Use for inline alerts, offline state or synchronization feedback.
class StatusBanner extends StatelessWidget {
  const StatusBanner({super.key, required this.title, this.message, required this.tone});

  final String title;
  final String? message;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = tone.colorsOf(context);
    final text = Theme.of(context).textTheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(child: Icon(tone.icon, color: foreground)),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: text.titleMedium?.copyWith(color: foreground)),
                if (message != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(message!, style: text.bodyMedium?.copyWith(color: foreground)),
                ],
              ],
            )),
          ],
        ),
      ),
    );
  }
}
