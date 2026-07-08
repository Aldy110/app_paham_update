class AnalysisResult {
  const AnalysisResult({
    required this.category,
    required this.summary,
  });

  final String category;
  final List<String> summary;

  static const notFound = AnalysisResult(
    category: 'Tidak ditemukan',
    summary: [
      'Dokumen belum dikenali',
      'Silakan periksa teks surat',
      'Gunakan sumber resmi',
    ],
  );
}
