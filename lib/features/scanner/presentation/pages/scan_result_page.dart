import 'package:flutter/material.dart';

import '../../domain/entities/scan_result.dart';

class ScanResultPage extends StatelessWidget {
  const ScanResultPage({
    required this.result,
    super.key,
  });

  final ScanResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Scan')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                result.image,
                height: 240,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'Hasil Pembacaan Surat',
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: SelectableText(
                  result.text,
                  style: textTheme.bodyLarge,
                ),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Analisis Knowledge Base akan ditambahkan pada tahap berikutnya.',
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.analytics_outlined),
              label: const Text('Lanjutkan Analisis'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.refresh, color: colorScheme.primary),
              label: const Text('Scan ulang'),
            ),
          ],
        ),
      ),
    );
  }
}
