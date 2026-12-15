import 'package:material_ui/material_ui.dart';

import '../tokens/app_breakpoints.dart';
import '../tokens/app_spacing.dart';

/// Layout for a Scaffold body, without creating navigation or a scroll view.
/// Give the child a bounded page area; it owns its scrolling behavior.
class PageLayout extends StatelessWidget {
  const PageLayout({super.key, required this.child, this.maxWidth = AppBreakpoints.contentMaxWidth});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: LayoutBuilder(builder: (context, constraints) {
      final padding = constraints.maxWidth < AppBreakpoints.medium
          ? AppSpacing.md : AppSpacing.lg;
      return Padding(
        padding: EdgeInsets.all(padding),
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: SizedBox(width: double.infinity, child: child),
          ),
        ),
      );
    }),
  );
}
