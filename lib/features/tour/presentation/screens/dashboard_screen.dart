import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/network/sync_queue_manager.dart';
import '../../domain/entities/site_stop.dart';
import '../providers/tour_providers.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stopsAsync = ref.watch(dailyStopsProvider);
    final pendingSyncCount = ref.watch(syncQueueProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MedRoute - Tournée du Jour'),
        actions: [
          if (pendingSyncCount > 0)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Chip(
                avatar: const Icon(Icons.sync, size: 18, color: Colors.white),
                label: Text(
                  '$pendingSyncCount en attente',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                backgroundColor: Colors.orange.shade800,
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: stopsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(child: Text('Erreur de chargement : $err')),
          data: (stops) {
            if (stops.isEmpty) {
              return const Center(
                child: Text(
                  'Aucun site programmé pour aujourd\'hui.',
                  style: TextStyle(fontSize: 18),
                ),
              );
            }

            final completedCount =
                stops.where((s) => s.status == SiteStatus.completed).length;

            return Column(
              children: [
                // Indicateur visuel : sites visités vs restants
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: Text(
                    'Progression : $completedCount / ${stops.length} sites validés',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: stops.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final stop = stops[index];
                      return _SiteStopCard(stop: stop);
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SiteStopCard extends StatelessWidget {
  final SiteStop stop;
  const _SiteStopCard({required this.stop});

  @override
  Widget build(BuildContext context) {
    final isCompleted = stop.status == SiteStatus.completed;

    return Card(
      elevation: stop.isUrgent ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: stop.isUrgent
              ? Colors.red.shade700
              : isCompleted
                  ? Colors.green.shade700
                  : Colors.grey.shade400,
          width: stop.isUrgent ? 2.5 : 1.5,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: isCompleted
            ? null
            : () => context.pushNamed(
                  'sitePickup',
                  pathParameters: {'siteId': stop.id},
                ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                isCompleted
                    ? Icons.check_circle
                    : stop.isUrgent
                        ? Icons.warning_amber_rounded
                        : Icons.local_hospital,
                size: 36,
                color: isCompleted
                    ? Colors.green.shade700
                    : stop.isUrgent
                        ? Colors.red.shade700
                        : Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (stop.isUrgent)
                      Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red.shade700,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'COURSE URGENTE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    Text(
                      stop.establishmentName,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(stop.address, style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, size: 32),
            ],
          ),
        ),
      ),
    );
  }
}