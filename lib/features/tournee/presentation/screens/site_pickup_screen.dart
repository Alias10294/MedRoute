import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/media/image_compressor.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/entities/pickup_site.dart';
import '../../domain/entities/tube_type.dart';
import '../providers/tournee_providers.dart';
import 'qr_scanner_screen.dart';

class SitePickupScreen extends ConsumerStatefulWidget {
  final String siteId;
  const SitePickupScreen({super.key, required this.siteId});

  @override
  ConsumerState<SitePickupScreen> createState() => _SitePickupScreenState();
}

class _SitePickupScreenState extends ConsumerState<SitePickupScreen> {
  final Map<String, int> _tubeCounts = {};
  final TextEditingController _incidentController = TextEditingController();
  final Map<String, File> _compressedPhotos = {};
  bool _isProcessing = false;

  @override
  void dispose() {
    _incidentController.dispose();
    super.dispose();
  }

  Future<Position?> _tryGetCurrentPosition() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return null;
      }
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          timeLimit: Duration(seconds: 4),
        ),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _handleCheckIn(
    PickupSite site, {
    bool withQrScan = false,
  }) async {
    if (withQrScan) {
      final scanned = await Navigator.of(context).push<String>(
        MaterialPageRoute(
          builder: (_) => QrScannerScreen(expectedSiteCode: site.siteCode),
        ),
      );
      if (scanned == null || !mounted) return;
    }

    setState(() => _isProcessing = true);
    final pos = await _tryGetCurrentPosition();
    final repo = ref.read(tourneeRepositoryProvider);
    final result = await repo.checkInSite(
      site: site,
      latitude: pos?.latitude,
      longitude: pos?.longitude,
    );

    if (!mounted) return;
    setState(() => _isProcessing = false);

    result.when(
      success: (updated) =>
          ref.read(tourneeProvider.notifier).updateSite(updated),
      failure: (err) => ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(err.message))),
    );
  }

  Future<void> _captureAndCompressPhoto(TubeType tube) async {
    if (_compressedPhotos.containsKey(tube.id) ||
        _compressedPhotos.length >= maxProofPhotosPerSite) {
      return;
    }

    final authNotifier = ref.read(authStateProvider.notifier);
    authNotifier.beginCameraCapture();
    setState(() => _isProcessing = true);
    try {
      final picked = await ImagePicker().pickImage(source: ImageSource.camera);
      if (picked == null || !mounted) return;

      final result = await ImageCompressorService().compressPhoto(
        File(picked.path),
      );
      if (!mounted) return;

      result.when(
        success: (file) => setState(() => _compressedPhotos[tube.id] = file),
        failure: (err) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(err.message),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        ),
      );
    } finally {
      authNotifier.endCameraCapture();
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _removePhoto(String tubeTypeId) async {
    final photo = _compressedPhotos.remove(tubeTypeId);
    if (photo == null) return;
    setState(() {});

    try {
      if (await photo.exists()) await photo.delete();
    } on FileSystemException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Impossible de supprimer cette photo : ${error.message}',
          ),
        ),
      );
    }
  }

  Future<void> _validateDeparture(PickupSite site) async {
    if (site.isPhotoRequired && _compressedPhotos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Preuve photographique obligatoire sur ce site avant le départ.',
          ),
        ),
      );
      return;
    }

    setState(() => _isProcessing = true);
    final repo = ref.read(tourneeRepositoryProvider);
    final result = await repo.completeSiteStop(
      site: site,
      tubes: _tubeCounts,
      compressedPhotoPaths: {
        for (final entry in _compressedPhotos.entries)
          entry.key: entry.value.path,
      },
      incidentReport: _incidentController.text.trim().isEmpty
          ? null
          : _incidentController.text.trim(),
    );

    if (!mounted) return;
    setState(() => _isProcessing = false);

    result.when(
      success: (updatedSite) {
        ref.read(tourneeProvider.notifier).markSiteCompleted(updatedSite);
        context.pop();
      },
      failure: (err) => ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(err.message))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final site = ref.watch(siteByIdProvider(widget.siteId));
    final tubeCatalog = ref.watch(tubeCatalogProvider);

    if (site == null) {
      return const Scaffold(body: Center(child: Text('Site introuvable')));
    }

    final hasCheckedIn = site.status == SiteStatus.inProgress;
    final canCheckIn =
        site.status == SiteStatus.pending || site.status == SiteStatus.delayed;

    return Scaffold(
      appBar: AppBar(title: Text(site.name)),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth >= 700;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: isTablet
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _buildSiteHeaderAndPhoto(
                                  site,
                                  hasCheckedIn,
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: _buildTubesSection(
                                  tubeCatalog,
                                  hasCheckedIn,
                                  site.isPhotoRequired,
                                ),
                              ),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _buildSiteHeaderAndPhoto(site, hasCheckedIn),
                              const SizedBox(height: 16),
                              if (hasCheckedIn)
                                _buildTubesSection(
                                  tubeCatalog,
                                  hasCheckedIn,
                                  site.isPhotoRequired,
                                ),
                            ],
                          ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: hasCheckedIn
                      ? ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.tertiary,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: _isProcessing
                              ? null
                              : () => _validateDeparture(site),
                          icon: const Icon(Icons.check_circle, size: 28),
                          label: Text(
                            _isProcessing
                                ? 'Enregistrement...'
                                : 'Pointer mon départ',
                          ),
                        )
                      : canCheckIn
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _isProcessing
                                  ? null
                                  : () => _handleCheckIn(site),
                              icon: const Icon(Icons.location_on, size: 28),
                              label: const Text('Pointer mon arrivée'),
                            ),
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: _isProcessing
                                  ? null
                                  : () =>
                                        _handleCheckIn(site, withQrScan: true),
                              icon: const Icon(Icons.qr_code_scanner, size: 24),
                              label: const Text(
                                'Pointer via Scan QR / Code-barres',
                              ),
                            ),
                          ],
                        )
                      : Text(
                          site.status == SiteStatus.completed
                              ? 'Ce site a déjà été validé.'
                              : 'Ce site est verrouillé et ne peut pas encore être traité.',
                          textAlign: TextAlign.center,
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSiteHeaderAndPhoto(PickupSite site, bool hasCheckedIn) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  site.address,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.vpn_key, color: Colors.amber),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          site.accessInstructions,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (hasCheckedIn) ...[
          const SizedBox(height: 16),
          TextField(
            controller: _incidentController,
            decoration: const InputDecoration(
              labelText: 'Signalement / Anomalie sur ce site (optionnel)',
              prefixIcon: Icon(Icons.report_problem_outlined),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTubesSection(
    List<TubeType> tubes,
    bool enabled,
    bool isPhotoRequired,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Prélèvements collectés',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'Photos justificatives : ${_compressedPhotos.length}/$maxProofPhotosPerSite'
          '${_compressedPhotos.isEmpty && isPhotoRequired ? ' (obligatoire)' : ''}',
          style: const TextStyle(fontSize: 13),
        ),
        const SizedBox(height: 10),
        ...tubes.map((tube) {
          final count = _tubeCounts[tube.id] ?? 0;
          final photo = _compressedPhotos[tube.id];
          final capColor = Color(
            int.parse(tube.capColorHex.replaceFirst('#', '0xFF')),
          );

          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      CircleAvatar(backgroundColor: capColor, radius: 16),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tube.label,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              tube.storageTemp,
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        iconSize: 30,
                        constraints: const BoxConstraints(
                          minWidth: 56,
                          minHeight: 56,
                        ),
                        onPressed: enabled && count > 0
                            ? () => setState(
                                () => _tubeCounts[tube.id] = count - 1,
                              )
                            : null,
                        icon: const Icon(Icons.remove),
                      ),
                      SizedBox(
                        width: 44,
                        child: Text(
                          '$count',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      IconButton.filled(
                        iconSize: 30,
                        constraints: const BoxConstraints(
                          minWidth: 56,
                          minHeight: 56,
                        ),
                        onPressed: enabled
                            ? () => setState(
                                () => _tubeCounts[tube.id] = count + 1,
                              )
                            : null,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  if (photo != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            photo,
                            width: 64,
                            height: 64,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Photo ajoutée pour ${tube.label}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Supprimer la photo',
                          onPressed: _isProcessing
                              ? null
                              : () => _removePhoto(tube.id),
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                  ],
                  if (enabled && photo == null) ...[
                    const SizedBox(height: 4),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed:
                            _isProcessing ||
                                _compressedPhotos.length >=
                                    maxProofPhotosPerSite
                            ? null
                            : () => _captureAndCompressPhoto(tube),
                        icon: const Icon(Icons.camera_alt_outlined),
                        label: const Text('Ajouter une photo pour ce type'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
