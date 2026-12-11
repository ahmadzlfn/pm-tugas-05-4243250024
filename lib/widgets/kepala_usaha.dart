import 'package:material_ui/material_ui.dart';

/// Bagian kepala: gambar usaha, nama usaha, dan deskripsi singkat.
/// Stateless: isinya tetap, tidak ada data yang berubah.
class KepalaUsaha extends StatelessWidget {
  const KepalaUsaha({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            'assets/images/header.jpg',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            // Fallback rapi jika berkas gambar belum tersedia.
            errorBuilder: (context, error, stackTrace) => Container(
              height: 180,
              width: double.infinity,
              color: skema.primaryContainer,
              child: Icon(
                Icons.restaurant,
                size: 64,
                color: skema.onPrimaryContainer,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('Dapur Kak Ros Medan', style: teks.headlineSmall),
        const SizedBox(height: 4),
        Text(
          'Usaha kuliner keluarga (fiktif) yang menyajikan masakan khas '
          'Medan dengan bumbu rumahan sejak 2015.',
          style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Fitur pemesanan belum tersedia')),
            );
          },
          icon: const Icon(Icons.chat_outlined),
          label: const Text('Pesan via WhatsApp'),
        ),
      ],
    );
  }
}
