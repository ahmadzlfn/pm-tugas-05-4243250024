import 'package:material_ui/material_ui.dart';

import 'tombol_favorit.dart';

/// Kartu untuk satu item menu.
/// Stateless: tampilannya hanya bergantung pada parameter [nama],
/// [harga], dan [kategori].
class KartuMenu extends StatelessWidget {
  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
  });

  final String nama;
  final int harga;
  final String kategori;

  /// Memformat angka menjadi "Rp 25.000" tanpa paket tambahan.
  String get _hargaRupiah {
    final angka = harga.toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (_) => '.',
        );
    return 'Rp $angka';
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nama, style: teks.titleMedium),
                  const SizedBox(height: 4),
                  Text(_hargaRupiah, style: teks.bodyMedium),
                  const SizedBox(height: 8),
                  Chip(label: Text(kategori)),
                ],
              ),
            ),
            // Bagian Stateful dibuat sekecil mungkin.
            TombolFavorit(namaMenu: nama),
          ],
        ),
      ),
    );
  }
}
