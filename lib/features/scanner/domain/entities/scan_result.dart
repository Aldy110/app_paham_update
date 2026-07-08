import 'dart:io';

class ScanResult {
  const ScanResult({
    required this.image,
    required this.text,
    required this.scannedAt,
  });

  final File image;
  final String text;
  final DateTime scannedAt;
}
