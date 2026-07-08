import 'package:flutter/material.dart';

import '../../domain/entities/analysis_result.dart';

class AnalysisResultPage extends StatelessWidget {
  const AnalysisResultPage({
    required this.result,
    super.key,
  });

  final AnalysisResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Analisis Surat')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          children: [
            Text('Kategori Surat:', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  result.category,
                  style: textTheme.bodyLarge,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Ringkasan:', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var index = 0; index < result.summary.length; index++)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom:
                              index == result.summary.length - 1 ? 0 : 12,
                        ),
                        child: Text(
                          '${index + 1}. ${result.summary[index]}',
                          style: textTheme.bodyLarge,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
