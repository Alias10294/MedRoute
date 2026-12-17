import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/pickup_site.dart';

class EmergencyAlertCard extends StatelessWidget {
  final PickupSite site;
  final VoidCallback onTap;

  const EmergencyAlertCard({
    super.key,
    required this.site,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final timeStr = DateFormat('HH:mm').format(site.cutOffTime);

    return Card(
      color: const Color(0xFFB71C1C),
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.warning_amber_rounded, color: Colors.amberAccent, size: 28),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'COURSE URGENTE ASSIGNÉE',
                      style: TextStyle(
                        color: Colors.amberAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 14,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Cut-off $timeStr',
                      style: const TextStyle(
                        color: Color(0xFFB71C1C),
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                site.name,
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                site.address,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              if (site.urgentReason != null) ...[
                const SizedBox(height: 8),
                Text(
                  'Motif : ${site.urgentReason}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
