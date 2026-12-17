import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_config.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../offline_sync/presentation/widgets/sync_status_banner.dart';
import '../../domain/entities/pickup_site.dart';
import '../providers/tournee_providers.dart';
import '../widgets/emergency_alert_card.dart';
import '../widgets/site_step_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  void _triggerDemoUrgentDispatch(BuildContext context, WidgetRef ref) {
    HapticFeedback.heavyImpact();
    final now = DateTime.now();
    ref.read(tourneeProvider.notifier).injectUrgentSite(
          PickupSite(
            id: 'urgent-${now.millisecondsSinceEpoch}',
            tourneeId: 'urgent-dispatch',
            siteCode: 'CHU-URG-99',
            name: 'Centre Hospitalier — Urgences Pédiatriques',
            address: 'Avenue Désandrouin, 59300 Valenciennes',
            latitude: 50.3655,
            longitude: 3.5110,
            accessInstructions: 'Accès direct parvis Urgences • Remise en main propre au cadre de santé.',
            scheduledTime: now.add(const Duration(minutes: 15)),
            cutOffTime: now.add(const Duration(minutes: 40)),
            isUrgent: true,
            urgentReason: 'Hémoculture critique — Acheminement immédiat plateau technique',
            isPhotoRequired: true,
            status: SiteStatus.pending,
          ),
        );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Color(0xFFB71C1C),
        content: Text(
          'ALERTE RÉGULATION : Nouvelle course urgente ajoutée en tête de tournée !',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Future<void> _showConfigurePinDialog(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Configurer mon code PIN'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          maxLength: 4,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Nouveau PIN (4 chiffres)',
            hintText: 'Ex: 2580',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () async {
              final err = await ref.read(authStateProvider.notifier).updateCourierPin(controller.text);
              if (!dialogContext.mounted) return;
              Navigator.of(dialogContext).pop();
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(err ?? 'Code PIN enregistré dans le coffre-fort matériel.'),
                ),
              );
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
    controller.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courier = ref.watch(authStateProvider).activeCourier;
    final allSites = ref.watch(tourneeProvider);

    final urgentSites = allSites.where((s) => s.isUrgent && s.status != SiteStatus.completed).toList();
    final regularSites = allSites.where((s) => !s.isUrgent).toList();
    final completedCount = allSites.where((s) => s.status == SiteStatus.completed).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Feuille de Route', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            icon: const Icon(Icons.pin_outlined),
            tooltip: 'Configurer le code PIN',
            onPressed: () => _showConfigurePinDialog(context, ref),
          ),
          IconButton(
            icon: const Icon(Icons.lock_outline),
            tooltip: 'Verrouiller l’écran (PIN)',
            onPressed: () => ref.read(authStateProvider.notifier).lockScreen(),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Déconnexion complète',
            onPressed: () => ref.read(authStateProvider.notifier).logoutCompletely(),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // En-tête Profil Coursier & Habilitations (Section 2.A.1)
            if (courier != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Theme.of(context).colorScheme.primary,
                            foregroundColor: Colors.white,
                            child: const Icon(Icons.person, size: 28),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  courier.fullName,
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                                ),
                                if (courier.assignedVehicle != null)
                                  Text(
                                    '${courier.assignedVehicle!.vehicleType} • ${courier.assignedVehicle!.plateNumber}',
                                    style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (courier.habilitations.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: courier.habilitations
                              .map(
                                (hab) => Chip(
                                  avatar: const Icon(Icons.verified_user, size: 16),
                                  label: Text(hab, style: const TextStyle(fontSize: 12)),
                                  visualDensity: VisualDensity.compact,
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 12),

            // Bandeau statut réseau & synchronisation Offline-First
            const SyncStatusBanner(),
            const SizedBox(height: 14),

            // Indicateur d'avancement visuel (Sites visités vs restants)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Avancement de la tournée',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          '$completedCount / ${allSites.length} sites',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        minHeight: 12,
                        value: allSites.isEmpty ? 0 : completedCount / allSites.length,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Section dédiée aux courses urgentes (Section 2.A.2)
            if (urgentSites.isNotEmpty) ...[
              ...urgentSites.map(
                (urgent) => EmergencyAlertCard(
                  site: urgent,
                  onTap: () => context.go('/dashboard/site/${urgent.id}'),
                ),
              ),
              const SizedBox(height: 8),
            ],

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Sites de prélèvement',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                ),
                if (AppConfig.isDemoMode)
                  TextButton.icon(
                    onPressed: () => _triggerDemoUrgentDispatch(context, ref),
                    icon: const Icon(Icons.notification_add, color: Color(0xFFB71C1C)),
                    label: const Text(
                      'Simuler Urgence',
                      style: TextStyle(color: Color(0xFFB71C1C), fontWeight: FontWeight.w700),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),

            for (int i = 0; i < regularSites.length; i++)
              SiteStepCard(
                stepNumber: i + 1,
                site: regularSites[i],
                onTap: () => context.go('/dashboard/site/${regularSites[i].id}'),
              ),
          ],
        ),
      ),
    );
  }
}
