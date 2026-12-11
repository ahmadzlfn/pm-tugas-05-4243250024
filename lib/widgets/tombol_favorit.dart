import 'package:material_ui/material_ui.dart';

/// Tombol favorit (ikon hati). Stateful karena menyimpan data yang
/// berubah akibat interaksi pengguna, yaitu status favorit.
class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key, required this.namaMenu});

  /// Nama menu, dipakai pada pesan SnackBar.
  final String namaMenu;

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _favorit = false;

  void _ubah() {
    // Ubah state di dalam setState agar layar diperbarui.
    setState(() => _favorit = !_favorit);

    final pesan = _favorit
        ? '${widget.namaMenu} ditambahkan ke favorit'
        : '${widget.namaMenu} dihapus dari favorit';

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _ubah,
      tooltip: _favorit ? 'Hapus dari favorit' : 'Tambah ke favorit',
      // Warna diambil dari tema, bukan ditulis langsung.
      color: Theme.of(context).colorScheme.primary,
      icon: Icon(_favorit ? Icons.favorite : Icons.favorite_border),
    );
  }
}
