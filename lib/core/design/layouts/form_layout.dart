import 'package:material_ui/material_ui.dart';

import '../tokens/app_spacing.dart';
import 'page_layout.dart';

/// Presentation only: use a Form above or inside this layout for validation.
class FormLayout extends StatelessWidget {
  const FormLayout({super.key, required this.fields, this.header, this.actions = const []});

  final Widget? header;
  final List<Widget> fields;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => PageLayout(
    maxWidth: 640,
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) ...[header!, const SizedBox(height: AppSpacing.lg)],
          for (var i = 0; i < fields.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.md),
            fields[i],
          ],
          if (actions.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            Wrap(alignment: WrapAlignment.end, spacing: AppSpacing.sm, runSpacing: AppSpacing.sm, children: actions),
          ],
        ],
      ),
    ),
  );
}
