import 'package:material_ui/material_ui.dart';

/// Informasi kontak: Card berisi tiga ListTile.
/// Stateless: data kontak tidak berubah selama aplikasi berjalan.
class KartuKontak extends StatelessWidget {
  const KartuKontak({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.location_on_outlined),
            title: Text('Jl. Contoh No. 12, Medan'),
            subtitle: Text('Alamat'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.schedule_outlined),
            title: Text('08.00 - 21.00 WIB'),
            subtitle: Text('Jam buka'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.phone_outlined),
            title: Text('+62 812-0000-0000'),
            subtitle: Text('Telepon / WhatsApp'),
          ),
        ],
      ),
    );
  }
}
