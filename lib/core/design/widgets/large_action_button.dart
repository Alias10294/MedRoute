import 'package:material_ui/material_ui.dart';

import '../tokens/app_sizes.dart';

/// Full-width action for field-oriented screens. Requires bounded width.
/// A minimum height, rather than a fixed height, permits text scaling.
class LargeActionButton extends StatelessWidget {
  const LargeActionButton({super.key, required this.onPressed, required this.child});

  final VoidCallback? onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: FilledButton(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, AppSizes.largeActionHeight),
      ),
      onPressed: onPressed,
      child: child,
    ),
  );
}
