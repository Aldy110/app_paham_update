import 'package:flutter/material.dart';

import '../../../summary/data/services/knowledge_base_service.dart';
import '../../../summary/presentation/pages/analysis_result_page.dart';
import '../../domain/entities/scan_result.dart';

class ScanResultPage extends StatefulWidget {
  const ScanResultPage({
    required this.result,
    super.key,
  });

  final ScanResult result;

  @override
  State<ScanResultPage> createState() => _ScanResultPageState();
}

class _ScanResultPageState extends State<ScanResultPage> {
  final KnowledgeBaseService _knowledgeBaseService = KnowledgeBaseService();
  bool _isAnalyzing = false;

  Future<void> _continueAnalysis() async {
    setState(() {
      _isAnalyzing = true;
    });

    try {
      final analysisResult =
          await _knowledgeBaseService.analyzeText(widget.result.text);

      if (!mounted) {
        return;
      }

      setState(() {
        _isAnalyzing = false;
      });

      await Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => AnalysisResultPage(result: analysisResult),
        ),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _isAnalyzing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menganalisis surat')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Pembacaan')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                widget.result.image,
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
                  widget.result.text,
                  style: textTheme.bodyLarge,
                ),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: _isAnalyzing ? null : _continueAnalysis,
              icon: _isAnalyzing
                  ? const SizedBox.square(
                      dimension: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : const Icon(Icons.analytics_outlined),
              label: Text(
                _isAnalyzing ? 'Menganalisis...' : 'Lanjutkan Analisis',
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.refresh),
              label: const Text('Scan ulang'),
            ),
          ],
        ),
      ),
    );
  }
}
