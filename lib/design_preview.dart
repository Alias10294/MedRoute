import 'package:material_ui/material_ui.dart';
import 'package:medroute/core/design/design.dart';

void main() => runApp(const DesignPreviewApp());

/// Standalone preview of the MedRoute design system.
/// Run with: flutter run -t lib/design_preview.dart
class DesignPreviewApp extends StatefulWidget {
  const DesignPreviewApp({super.key});

  @override
  State<DesignPreviewApp> createState() => _DesignPreviewAppState();
}

class _DesignPreviewAppState extends State<DesignPreviewApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MedRoute — Design preview',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _TourPreview(
        onToggleTheme: (isDark) => setState(() {
          _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
        }),
      ),
    );
  }
}

class _TourPreview extends StatelessWidget {
  const _TourPreview({required this.onToggleTheme});

  final ValueChanged<bool> onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.medical_services_outlined, color: colors.primary),
            const SizedBox(width: 10),
            const Text('MedRoute'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: isDark ? 'Thème clair' : 'Thème sombre',
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
            onPressed: () => onToggleTheme(isDark),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                Text('Votre tournée', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  'Mardi 15 décembre · Secteur Valenciennes',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Progression du jour', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text('2 / 5', style: theme.textTheme.headlineMedium?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.bold,
                            )),
                            const SizedBox(width: 10),
                            Text('sites validés', style: theme.textTheme.bodyMedium),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const LinearProgressIndicator(value: 0.4),
                        const SizedBox(height: 12),
                        Text('3 collectes restantes', style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        )),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text('Prochaine collecte', style: theme.textTheme.titleLarge),
                const SizedBox(height: 12),
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.priority_high_rounded, color: colors.error, size: 20),
                            const SizedBox(width: 4),
                            Text('Collecte urgente', style: theme.textTheme.labelLarge?.copyWith(
                              color: colors.error,
                              fontWeight: FontWeight.w600,
                            )),
                            const Spacer(),
                            const Text('10 h 30'),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text('Centre hospitalier', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 4),
                        Text('Valenciennes · 12 tubes à collecter', style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        )),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () => _showPickup(context),
                            icon: const Icon(Icons.arrow_forward_rounded),
                            label: const Text('Ouvrir la collecte'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text('À suivre', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Card(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _StopTile(
                        name: 'Laboratoire des Tertiales',
                        details: '11 h 15 · 8 tubes',
                        icon: Icons.science_outlined,
                        onTap: () => _showPickup(context, name: 'Laboratoire des Tertiales', details: '8 tubes à collecter'),
                      ),
                      const Divider(height: 1, indent: 56),
                      _StopTile(
                        name: 'Cabinet médical du Centre',
                        details: '12 h 00 · 5 tubes',
                        icon: Icons.local_hospital_outlined,
                        onTap: () => _showPickup(context, name: 'Cabinet médical du Centre', details: '5 tubes à collecter'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showPickup(BuildContext context, {
    String name = 'Centre hospitalier',
    String details = '12 tubes à collecter',
  }) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(name),
        content: Text('$details.\n\nDonnées fictives de prévisualisation.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
}

class _StopTile extends StatelessWidget {
  const _StopTile({
    required this.name,
    required this.details,
    required this.icon,
    required this.onTap,
  });

  final String name;
  final String details;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(name),
      subtitle: Text(details),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}
