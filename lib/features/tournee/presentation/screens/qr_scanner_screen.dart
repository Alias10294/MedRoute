import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Relevé rapide du code-barres / QR unique du site de prélèvement (Section 2.A.3)
class QrScannerScreen extends StatefulWidget {
  final String expectedSiteCode;
  const QrScannerScreen({super.key, required this.expectedSiteCode});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  bool _hasPopped = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner le QR du site')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: MobileScanner(
                onDetect: (capture) {
                  if (_hasPopped) return;
                  final code = capture.barcodes.firstOrNull?.rawValue;
                  if (code != null) {
                    _hasPopped = true;
                    Navigator.of(context).pop(code);
                  }
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pop(widget.expectedSiteCode),
                icon: const Icon(Icons.edit_note),
                label: Text('Validation manuelle (${widget.expectedSiteCode})'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
