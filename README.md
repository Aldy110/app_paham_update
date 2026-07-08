# Paham

Paham adalah aplikasi mobile Flutter offline-first untuk membantu masyarakat memahami surat atau pengumuman resmi, mendengar ringkasan, dan memeriksa indikasi awal hoaks gambar.

## Status

STEP 1 selesai:

- Struktur project Flutter
- Theme Material Design 3
- Navigasi antar halaman utama
- Home screen dengan logo, tagline, dan menu besar
- Placeholder screen untuk fitur Scan Surat, Cek Keaslian Gambar, Hoaks Terbaru, dan Riwayat

Tahap Scan Surat + OCR selesai:

- Ambil foto dari kamera
- Pilih gambar dari galeri
- Request permission kamera dan galeri
- OCR dengan Google ML Kit Text Recognition
- Halaman hasil pembacaan surat
- Error handling untuk teks kosong atau gambar yang tidak terbaca

## Menjalankan

Pastikan Flutter sudah terpasang, lalu jalankan:

```bash
flutter pub get
flutter run
```
