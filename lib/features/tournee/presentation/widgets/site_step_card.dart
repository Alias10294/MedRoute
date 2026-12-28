import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/pickup_site.dart';

class SiteStepCard extends StatelessWidget {
  final int stepNumber;
  final PickupSite site;
  final VoidCallback? onTap;

  const SiteStepCard({
    super.key,
    required this.stepNumber,
    required this.site,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isLocked = site.status == SiteStatus.locked;
    final isCompleted = site.status == SiteStatus.completed;
    final isInProgress = site.status == SiteStatus.inProgress;
    final scheduled = DateFormat('HH:mm').format(site.scheduledTime);
    final cutOff = DateFormat('HH:mm').format(site.cutOffTime);

    final (statusLabel, badgeColor) = switch (site.status) {
      SiteStatus.locked => ('Verrouillé', Colors.grey),
      SiteStatus.pending => ('À collecter', const Color(0xFF0052CC)),
      SiteStatus.inProgress => ('Sur place', Colors.orange.shade800),
      SiteStatus.completed => ('Validé', const Color(0xFF1B873F)),
      SiteStatus.delayed => ('Retard', Colors.red.shade700),
    };

    return Opacity(
      opacity: isLocked ? 0.6 : 1.0,
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: isLocked || isCompleted ? null : onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: badgeColor,
                  foregroundColor: Colors.white,
                  child: isCompleted
                      ? const Icon(Icons.check, size: 26)
                      : isLocked
                      ? const Icon(Icons.lock, size: 22)
                      : Text(
                          '$stepNumber',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: badgeColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              statusLabel,
                              style: TextStyle(
                                color: badgeColor,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Text(
                            'Prévu $scheduled • Limite $cutOff',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        site.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        site.address,
                        style: const TextStyle(fontSize: 13.5),
                      ),
                      if (isInProgress) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Arrivée pointée — Touchez pour terminer la saisie',
                          style: TextStyle(
                            color: Colors.orange.shade900,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (!isLocked && !isCompleted)
                  const Icon(Icons.chevron_right_rounded, size: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
