import 'package:flutter/material.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../widgets/paham_menu_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          children: [
            const _Header(),
            const SizedBox(height: 28),
            PahamMenuButton(
              icon: Icons.document_scanner_outlined,
              title: 'Scan Surat',
              subtitle: 'Foto surat lalu lihat teks dan ringkasan.',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.scanner),
            ),
            const SizedBox(height: 14),
            PahamMenuButton(
              icon: Icons.image_search_outlined,
              title: 'Cek Keaslian Gambar',
              subtitle: 'Periksa indikasi awal gambar yang mencurigakan.',
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.detection),
            ),
            const SizedBox(height: 14),
            PahamMenuButton(
              icon: Icons.campaign_outlined,
              title: 'Hoaks Terbaru',
              subtitle: 'Lihat daftar informasi palsu dari data tersimpan.',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.hoax),
            ),
            const SizedBox(height: 14),
            PahamMenuButton(
              icon: Icons.history_outlined,
              title: 'Riwayat',
              subtitle: 'Buka kembali hasil scan yang pernah disimpan.',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.history),
            ),
            const SizedBox(height: 24),
            Text(
              AppStrings.summaryDisclaimer,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Container(
          width: 92,
          height: 92,
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.record_voice_over_outlined,
            color: Colors.white,
            size: 44,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          AppStrings.appName,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: colorScheme.primary,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.tagline,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}
