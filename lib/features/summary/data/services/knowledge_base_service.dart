import 'dart:convert';

import 'package:flutter/services.dart';

import '../../domain/entities/analysis_result.dart';

class KnowledgeBaseService {
  Future<List<Map<String, dynamic>>> loadKnowledgeBase() async {
    final data = await rootBundle.loadString('assets/data/knowledge_base.json');
    final decoded = jsonDecode(data) as List<dynamic>;

    return decoded.cast<Map<String, dynamic>>();
  }

  Future<AnalysisResult> analyzeText(String ocrText) async {
    final normalizedText = ocrText.toLowerCase();
    final knowledgeBase = await loadKnowledgeBase();

    for (final item in knowledgeBase) {
      final keywords = (item['keywords'] as List<dynamic>)
          .map((keyword) => keyword.toString().toLowerCase())
          .toList();

      final isMatch = keywords.any(normalizedText.contains);
      if (!isMatch) {
        continue;
      }

      final summary = (item['summary'] as List<dynamic>)
          .map((point) => point.toString())
          .take(3)
          .toList();

      return AnalysisResult(
        category: item['category'].toString(),
        summary: _ensureThreePoints(summary),
      );
    }

    return AnalysisResult.notFound;
  }

  List<String> _ensureThreePoints(List<String> summary) {
    if (summary.length >= 3) {
      return summary.take(3).toList();
    }

    return [
      ...summary,
      ...AnalysisResult.notFound.summary,
    ].take(3).toList();
  }
}
