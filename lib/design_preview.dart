import 'package:material_ui/material_ui.dart';
import 'core/design/design.dart';

void main() => runApp(const DesignPreview());

class DesignPreview extends StatefulWidget {
  const DesignPreview({super.key});

  @override
  State<DesignPreview> createState() => _DesignPreviewState();
}

class _DesignPreviewState extends State<DesignPreview> {
  ThemeMode mode = ThemeMode.system;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'MedRoute Design Preview',
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    themeMode: mode,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('MedRoute — Design'),
        actions: [
          PopupMenuButton<ThemeMode>(
            tooltip: 'Thème',
            onSelected: (value) => setState(() => mode = value),
            itemBuilder: (_) => const [
              PopupMenuItem(value: ThemeMode.system, child: Text('Système')),
              PopupMenuItem(value: ThemeMode.light, child: Text('Clair')),
              PopupMenuItem(value: ThemeMode.dark, child: Text('Sombre')),
            ],
          ),
        ],
      ),
      body: PageLayout(child: ListView(
        children: [
          const PageHeader(title: 'Design system', subtitle: 'Aperçu des composants et des couleurs'),
          const SizedBox(height: AppSpacing.lg),
          const _PalettePreview(),
          const SizedBox(height: AppSpacing.lg),
          Wrap(spacing: AppSpacing.sm, runSpacing: AppSpacing.sm, children: [
            for (final (label, tone) in const [
              ('En attente', StatusTone.neutral), ('En cours', StatusTone.info),
              ('Validé', StatusTone.success), ('Retardé', StatusTone.warning),
              ('Urgent', StatusTone.urgent), ('Hors ligne', StatusTone.offline),
              ('Erreur', StatusTone.error),
            ]) StatusBadge(label: label, tone: tone),
          ]),
          const SizedBox(height: AppSpacing.md),
          const StatusBanner(title: 'Mode hors ligne', message: 'Données enregistrées localement.', tone: StatusTone.offline),
          const SizedBox(height: AppSpacing.md),
          Wrap(spacing: AppSpacing.sm, runSpacing: AppSpacing.sm, children: [
            FilledButton(onPressed: () {}, child: const Text('Action principale')),
            OutlinedButton(onPressed: () {}, child: const Text('Action secondaire')),
            const FilledButton(onPressed: null, child: Text('Désactivé')),
          ]),
          const SizedBox(height: AppSpacing.md),
          LargeActionButton(onPressed: () {}, child: const Text('Pointer mon arrivée')),
          const SizedBox(height: AppSpacing.md),
          const TextField(decoration: InputDecoration(labelText: 'Nom du site')),
          const SizedBox(height: AppSpacing.md),
          const Card(child: Padding(padding: EdgeInsets.all(AppSpacing.md), child: Text('Carte de prélèvement'))),
          const FeedbackState(icon: Icons.inbox_outlined, title: 'Aucun résultat', message: 'Exemple d’état vide.'),
          const LoadingState(label: 'Chargement'),
        ],
      )),
    ),
  );
}

class _PalettePreview extends StatelessWidget {
  const _PalettePreview();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final s = context.semanticColors;
    final roles = [
      ('Primary', c.primary, c.onPrimary), ('Primary container', c.primaryContainer, c.onPrimaryContainer),
      ('Secondary', c.secondary, c.onSecondary), ('Secondary container', c.secondaryContainer, c.onSecondaryContainer),
      ('Surface', c.surface, c.onSurface), ('Container', c.surfaceContainer, c.onSurface),
      ('Error', c.error, c.onError), ('Success', s.success, s.onSuccess),
      ('Warning', s.warning, s.onWarning), ('Info', s.info, s.onInfo),
      ('Urgent', s.urgent, s.onUrgent), ('Offline', s.offline, s.onOffline),
    ];
    return Wrap(
      spacing: AppSpacing.sm, runSpacing: AppSpacing.sm,
      children: [for (final (name, background, foreground) in roles)
        Container(
          width: 144,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(AppRadius.md), border: Border.all(color: c.outlineVariant)),
          child: Text(name, style: context.typography.labelLarge?.copyWith(color: foreground)),
        ),
      ],
    );
  }
}
