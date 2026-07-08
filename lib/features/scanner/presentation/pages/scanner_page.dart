import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../domain/entities/scan_result.dart';
import '../providers/scanner_providers.dart';
import '../widgets/scanner_action_button.dart';
import 'scan_result_page.dart';

class ScannerPage extends ConsumerStatefulWidget {
  const ScannerPage({super.key});

  @override
  ConsumerState<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends ConsumerState<ScannerPage> {
  final ImagePicker _imagePicker = ImagePicker();
  bool _isProcessing = false;
  String? _errorMessage;

  Future<void> _pickAndRead(ImageSource source) async {
    final hasPermission = await _requestPermission(source);
    if (!mounted) {
      return;
    }

    if (!hasPermission) {
      setState(() {
        _errorMessage =
            'Izin belum diberikan. Aktifkan izin kamera atau galeri untuk melanjutkan.';
      });
      return;
    }

    setState(() {
      _isProcessing = true;
      _errorMessage = null;
    });

    try {
      final pickedImage = await _imagePicker.pickImage(
        source: source,
        imageQuality: 88,
        maxWidth: 1800,
      );

      if (pickedImage == null) {
        if (mounted) {
          setState(() {
            _isProcessing = false;
          });
        }
        return;
      }

      final imageFile = File(pickedImage.path);
      final text = await ref.read(ocrServiceProvider).extractText(imageFile);

      if (!mounted) {
        return;
      }

      if (text.isEmpty) {
        setState(() {
          _isProcessing = false;
          _errorMessage =
              'Surat tidak dapat dibaca.\nCoba ambil foto dengan cahaya cukup dan posisi lebih jelas.';
        });
        return;
      }

      setState(() {
        _isProcessing = false;
      });

      await Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => ScanResultPage(
            result: ScanResult(
              image: imageFile,
              text: text,
              scannedAt: DateTime.now(),
            ),
          ),
        ),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _isProcessing = false;
        _errorMessage =
            'Surat tidak dapat dibaca.\nCoba ambil foto dengan cahaya cukup dan posisi lebih jelas.';
      });
    }
  }

  Future<bool> _requestPermission(ImageSource source) async {
    if (source == ImageSource.camera) {
      return _requestSinglePermission(Permission.camera);
    }

    if (Platform.isAndroid) {
      final hasPhotoAccess = await _requestSinglePermission(Permission.photos);
      if (hasPhotoAccess) {
        return true;
      }

      return _requestSinglePermission(Permission.storage);
    }

    return _requestSinglePermission(Permission.photos);
  }

  Future<bool> _requestSinglePermission(Permission permission) async {
    var status = await permission.status;
    if (status.isGranted || status.isLimited) {
      return true;
    }

    status = await permission.request();
    return status.isGranted || status.isLimited;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Scan Surat')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          children: [
            Icon(
              Icons.document_scanner_outlined,
              size: 76,
              color: colorScheme.primary,
            ),
            const SizedBox(height: 18),
            Text(
              'Foto Surat atau Pengumuman',
              textAlign: TextAlign.center,
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Text(
              'Pastikan tulisan terlihat jelas, tidak terlalu gelap, dan seluruh bagian surat masuk dalam gambar.',
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 28),
            if (_isProcessing) ...[
              const Center(child: CircularProgressIndicator()),
              const SizedBox(height: 16),
              Text(
                'Sedang membaca teks surat...',
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),
            ] else ...[
              ScannerActionButton(
                icon: Icons.camera_alt_outlined,
                label: 'Ambil Foto',
                onPressed: () => _pickAndRead(ImageSource.camera),
              ),
              const SizedBox(height: 14),
              ScannerActionButton(
                icon: Icons.photo_library_outlined,
                label: 'Pilih Dari Galeri',
                onPressed: () => _pickAndRead(ImageSource.gallery),
              ),
            ],
            if (_errorMessage != null) ...[
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 36,
                        color: colorScheme.error,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            _errorMessage = null;
                          });
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Scan ulang'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
