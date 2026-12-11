import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pm_tugas_05_4243250024/main.dart';
import 'package:pm_tugas_05_4243250024/widgets/tombol_favorit.dart';

void main() {
  testWidgets('Menekan tombol favorit mengubah ikon hati pada halaman',
      (tester) async {
    await tester.pumpWidget(const UmkmApp());

    // Awalnya semua menu belum difavoritkan.
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(daftarMenu.length));
    expect(find.byIcon(Icons.favorite), findsNothing);

    final tombolPertama = find.byIcon(Icons.favorite_border).first;
    await tester.ensureVisible(tombolPertama);
    await tester.pumpAndSettle();
    await tester.tap(tombolPertama);
    await tester.pump();

    // Satu ikon terisi, sisanya tetap kosong, dan SnackBar muncul.
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(
      find.byIcon(Icons.favorite_border),
      findsNWidgets(daftarMenu.length - 1),
    );
    expect(find.text('Soto Medan ditambahkan ke favorit'), findsOneWidget);
  });

  testWidgets('Tombol favorit dapat dihidupkan lalu dimatikan lagi',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(child: TombolFavorit(namaMenu: 'Menu Uji')),
        ),
      ),
    );

    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    await tester.tap(find.byType(IconButton));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.byType(IconButton));
    await tester.pump();
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
  });
}
