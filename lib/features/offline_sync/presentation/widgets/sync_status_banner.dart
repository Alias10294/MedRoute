import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/connectivity_provider.dart';
import '../../data/services/sync_queue_worker.dart';
import '../providers/sync_status_provider.dart';

class SyncStatusBanner extends ConsumerWidget {
  const SyncStatusBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOnlineAsync = ref.watch(isOnlineProvider);
    final pendingCountAsync = ref.watch(pendingSyncCountProvider);
    final syncErrorAsync = ref.watch(syncErrorProvider);

    final isOnline = isOnlineAsync.valueOrNull ?? true;
    final pendingCount = pendingCountAsync.valueOrNull ?? 0;
    final syncError = syncErrorAsync.valueOrNull;

    if (isOnline && pendingCount == 0) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF1B873F).withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF1B873F), width: 1.2),
        ),
        child: const Row(
          children: [
            Icon(Icons.cloud_done_rounded, color: Color(0xFF1B873F), size: 22),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Connecté au plateau central • Toutes les données sont synchronisées',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade800, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(
            syncError != null
                ? Icons.sync_problem_rounded
                : isOnline
                ? Icons.sync_rounded
                : Icons.wifi_off_rounded,
            color: syncError != null
                ? Theme.of(context).colorScheme.error
                : Colors.amber.shade900,
            size: 26,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  syncError != null
                      ? 'Synchronisation interrompue'
                      : isOnline
                      ? 'Synchronisation en cours ($pendingCount en attente)'
                      : 'Mode Hors-Ligne (Zone blanche) — Sauvegarde chiffrée active',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                if (syncError != null)
                  Text(
                    syncError,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                      fontSize: 12,
                    ),
                  ),
                if (pendingCount > 0)
                  Text(
                    '$pendingCount opération(s) en file d’attente sécurisée',
                    style: const TextStyle(fontSize: 12),
                  ),
              ],
            ),
          ),
          if (isOnline && pendingCount > 0)
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Forcer la synchronisation',
              onPressed: () => ref.read(syncQueueWorkerProvider).processQueue(),
            ),
        ],
      ),
    );
  }
}
