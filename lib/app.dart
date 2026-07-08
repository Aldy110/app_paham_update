import 'package:flutter/material.dart';

import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/detection/presentation/detection_screen.dart';
import 'features/history/presentation/history_screen.dart';
import 'features/hoax/presentation/hoax_feed_screen.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/scanner/presentation/scanner_screen.dart';

class PahamApp extends StatelessWidget {
  const PahamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Paham',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) => const HomeScreen(),
        AppRoutes.scanner: (_) => const ScannerScreen(),
        AppRoutes.detection: (_) => const DetectionScreen(),
        AppRoutes.hoax: (_) => const HoaxFeedScreen(),
        AppRoutes.history: (_) => const HistoryScreen(),
      },
    );
  }
}
