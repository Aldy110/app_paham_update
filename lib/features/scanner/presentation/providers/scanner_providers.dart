import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/services/ocr_service.dart';

final ocrServiceProvider = Provider<OCRService>((ref) {
  return OCRService();
});
