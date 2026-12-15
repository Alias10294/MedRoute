import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/sample_tube.dart';
import '../../domain/entities/site_stop.dart';
import '../providers/tour_providers.dart';

class SitePickupScreen extends ConsumerStatefulWidget {
  final String siteId;
  const SitePickupScreen({super.key, required this.siteId});

  @override
  ConsumerState<SitePickupScreen> createState() => _SitePickupScreenState();
}

class _SitePickupScreenState extends ConsumerState<SitePickupScreen> {
  final Map<String, int> _tubeCounts = {};
  File? _capturedPhoto;
  bool _isSubmitting = false;

  Future<void> _pickProofPhoto() async {
    final XFile? picked;
    try {
      picked = await ImagePicker().pickImage(source: ImageSource.camera);
    } on PlatformException {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Impossible d’accéder à la caméra. Vérifiez les permissions.',
          ),
        ),
      );
      return;
    }

    final pickedPath = picked?.path;
    if (!mounted || pickedPath == null) return;
    setState(() {
      _capturedPhoto = File(pickedPath);
    });
  }

  Future<void> _submitPickup(SiteStop stop) async {
    if (_capturedPhoto == null) return;
    setState(() => _isSubmitting = true);

    final updatedTubes = stop.tubes
        .map(
          (t) =>
              t.copyWith(collectedCount: _tubeCounts[t.id] ?? t.collectedCount),
        )
        .toList();

    Failure? failure;
    try {
      failure = await ref
          .read(dailyStopsProvider.notifier)
          .validateDeparture(
            stop: stop.copyWith(tubes: updatedTubes),
            rawPhotoFile: _capturedPhoto!,
          );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }

    if (!mounted) return;
    if (failure == null) {
      context.pop();
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failure.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final stopAsync = ref.watch(siteStopByIdProvider(widget.siteId));
    return stopAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) =>
          Scaffold(body: Center(child: Text('Erreur de chargement : $error'))),
      data: (stop) {
        if (stop == null) {
          return const Scaffold(body: Center(child: Text('Site introuvable.')));
        }
        return _buildPickupScreen(context, stop);
      },
    );
  }

  Widget _buildPickupScreen(BuildContext context, SiteStop stop) {
    final isArrived = stop.status == SiteStatus.arrived;

    return Scaffold(
      appBar: AppBar(
        title: Text(stop.establishmentName),
        backgroundColor: stop.isUrgent ? Colors.red.shade800 : null,
        foregroundColor: stop.isUrgent ? Colors.white : null,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Consignes d'accès critiques en encadré haute lisibilité
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade100,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.amber.shade800,
                        width: 2,
                      ),
                    ),
                    child: Text(
                      'Consignes : ${stop.accessInstructions}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Étape 1 : Pointage d'arrivée
                  if (!isArrived)
                    ElevatedButton.icon(
                      onPressed: () async {
                        final failure = await ref
                            .read(dailyStopsProvider.notifier)
                            .checkIn(stop.id);
                        if (!context.mounted || failure == null) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(failure.toString())),
                        );
                      },
                      icon: const Icon(Icons.location_on, size: 28),
                      label: const Text('POINTER MON ARRIVÉE'),
                    )
                  else ...[
                    // Étape 2 : Saisie rapide des tubes avec repère couleur
                    Expanded(
                      child: ListView.separated(
                        itemCount: stop.tubes.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final tube = stop.tubes[index];
                          final count =
                              _tubeCounts[tube.id] ?? tube.collectedCount;
                          return _TubeCounterCard(
                            tube: tube,
                            count: count,
                            onChanged: (val) =>
                                setState(() => _tubeCounts[tube.id] = val),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Étape 3 : Preuve photographique
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 60),
                        side: BorderSide(
                          color: _capturedPhoto != null
                              ? Colors.green
                              : Colors.blue,
                          width: 2,
                        ),
                      ),
                      onPressed: _pickProofPhoto,
                      icon: Icon(
                        _capturedPhoto != null
                            ? Icons.check_circle
                            : Icons.camera_alt,
                        color: _capturedPhoto != null
                            ? Colors.green
                            : Colors.blue,
                        size: 28,
                      ),
                      label: Text(
                        _capturedPhoto != null
                            ? 'PHOTO PREUVE ENREGISTRÉE'
                            : 'PRENDRE PHOTO DES LOTS',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Étape 4 : Validation du départ
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: (_capturedPhoto == null || _isSubmitting)
                          ? null
                          : () => _submitPickup(stop),
                      child: _isSubmitting
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('VALIDER LE DÉPART'),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TubeCounterCard extends StatelessWidget {
  final SampleTube tube;
  final int count;
  final ValueChanged<int> onChanged;

  const _TubeCounterCard({
    required this.tube,
    required this.count,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorValue = int.tryParse(
      tube.colorHex.replaceFirst('#', ''),
      radix: 16,
    );
    final badgeColor = colorValue == null
        ? Colors.blueGrey
        : Color(colorValue <= 0xFFFFFF ? 0xFF000000 | colorValue : colorValue);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 48,
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tube.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Conservation : ${tube.temperature}',
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
          IconButton.filledTonal(
            iconSize: 32,
            onPressed: count > 0 ? () => onChanged(count - 1) : null,
            icon: const Icon(Icons.remove),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '$count',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
          ),
          IconButton.filled(
            iconSize: 32,
            onPressed: () => onChanged(count + 1),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
