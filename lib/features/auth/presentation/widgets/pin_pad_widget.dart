import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

/// Pavé numérique terrain haute ergonomie (boutons >= 64dp utilisables avec des gants)
class PinPadWidget extends StatelessWidget {
  final String currentPin;
  final bool isLoading;
  final ValueChanged<String> onDigitPressed;
  final VoidCallback onBackspacePressed;

  const PinPadWidget({
    super.key,
    required this.currentPin,
    required this.isLoading,
    required this.onDigitPressed,
    required this.onBackspacePressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Indicateurs visuels des 4 chiffres du code PIN
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (index) {
            final filled = index < currentPin.length;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.symmetric(horizontal: 10),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: filled ? colorScheme.primary : Colors.transparent,
                border: Border.all(color: colorScheme.primary, width: 2.5),
              ),
            );
          }),
        ),
        const SizedBox(height: 24),
        // Grille tactile 3x4
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.25,
            children: [
              for (final digit in ['1', '2', '3', '4', '5', '6', '7', '8', '9'])
                _buildKey(
                  context,
                  label: digit,
                  onTap: isLoading
                      ? null
                      : () {
                          HapticFeedback.lightImpact();
                          onDigitPressed(digit);
                        },
                ),
              const SizedBox.shrink(),
              _buildKey(
                context,
                label: '0',
                onTap: isLoading
                    ? null
                    : () {
                        HapticFeedback.lightImpact();
                        onDigitPressed('0');
                      },
              ),
              _buildBackspaceKey(
                context,
                onTap: isLoading
                    ? null
                    : () {
                        HapticFeedback.selectionClick();
                        onBackspacePressed();
                      },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKey(BuildContext context, {required String label, VoidCallback? onTap}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(64, 64),
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: onTap,
      child: Text(
        label,
        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
      ),
    );
  }

  Widget _buildBackspaceKey(BuildContext context, {VoidCallback? onTap}) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, 64),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: onTap,
      child: const Icon(Icons.backspace_outlined, size: 28),
    );
  }
}
