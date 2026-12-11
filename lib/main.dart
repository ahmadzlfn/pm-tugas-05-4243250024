import 'package:material_ui/material_ui.dart';

import 'widgets/kartu_kontak.dart';
import 'widgets/kartu_menu.dart';
import 'widgets/kepala_usaha.dart';

/// Satu-satunya warna yang ditulis langsung (seed color).
/// Seluruh warna lain diturunkan lewat ColorScheme.fromSeed.
const Color _seedColor = Color(0xFFB5541C);

void main() => runApp(const UmkmApp());

/// Akar aplikasi. Stateless: hanya mengatur tema, tidak punya data berubah.
class UmkmApp extends StatelessWidget {
  const UmkmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu UMKM Kuliner Medan',
      debugShowCheckedModeBanner: false,
      // Tema terang dan gelap diturunkan dari satu seed color.
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
      ),
      // Mengikuti pengaturan terang/gelap perangkat.
      themeMode: ThemeMode.system,
      home: const HalamanMenu(),
    );
  }
}

/// Data sederhana untuk satu item menu.
class ItemMenu {
  const ItemMenu(this.nama, this.harga, this.kategori);

  final String nama;
  final int harga;
  final String kategori;
}

/// Daftar menu (minimal 4 sesuai ketentuan tugas).
const List<ItemMenu> daftarMenu = [
  ItemMenu('Soto Medan', 25000, 'Makanan Berat'),
  ItemMenu('Lontong Medan', 22000, 'Makanan Berat'),
  ItemMenu('Mie Gomak', 28000, 'Makanan Berat'),
  ItemMenu('Bika Ambon', 35000, 'Kue'),
  ItemMenu('Teh Tarik Medan', 12000, 'Minuman'),
];

/// Halaman utama. Stateless: seluruh data dikirim lewat parameter,
/// bagian yang berubah (favorit) diisolasi di TombolFavorit.
class HalamanMenu extends StatelessWidget {
  const HalamanMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Dapur Kak Ros Medan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const KepalaUsaha(),
            const SizedBox(height: 16),
            const KartuKontak(),
            const SizedBox(height: 24),
            Text('Daftar Menu', style: teks.titleLarge),
            const SizedBox(height: 8),
            for (final menu in daftarMenu)
              KartuMenu(
                nama: menu.nama,
                harga: menu.harga,
                kategori: menu.kategori,
              ),
          ],
        ),
      ),
    );
  }
}
