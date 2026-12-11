# Tugas Rutin 5 — Halaman Menu UMKM Kuliner Medan

Mata Kuliah Pemrograman Mobile (3KOM40215) · Pertemuan 5 · Program Studi Ilmu Komputer, Universitas Negeri Medan

## (a) Identitas

| Data | Isian |
|---|---|
| Nama | `Ahmad Zulfan Hafiz Harahap` |
| NIM | `4243250024` |
| Kelas | `PSIK24D` |

Aplikasi: halaman menu untuk usaha kuliner fiktif **Dapur Kak Ros Medan** (Flutter, Material Design 3, `material_ui`).

## (b) Tangkapan Layar

| Mode Terang | Mode Gelap |
|---|---|
| `screenshots/Screenshot 2026-12-11 165309.png` | `screenshots/Screenshot 2026-12-11 165032.png` |

## (c) Diagram Widget Tree

Penanda: 🟦 **Stateless** · 🟧 **Stateful**.

```mermaid
graph TD
  A["UmkmApp 🟦 Stateless"] --> B[MaterialApp]
  B --> C["HalamanMenu 🟦 Stateless"]
  C --> D[Scaffold]
  D --> E[AppBar]
  D --> F[SingleChildScrollView]
  F --> G[Column]
  G --> H["KepalaUsaha 🟦 Stateless"]
  H --> H1["Image.asset + fallback, Text, FilledButton"]
  G --> I["KartuKontak 🟦 Stateless"]
  I --> I1["Card → ListTile x3"]
  G --> J["KartuMenu x5 🟦 Stateless"]
  J --> K["Card → Row"]
  K --> L["Text nama, Text harga, Chip kategori"]
  K --> M["TombolFavorit 🟧 Stateful"]
  M --> N["IconButton → Icon hati (+ SnackBar)"]
```

Versi teks:

```
UmkmApp (Stateless)
└─ MaterialApp
   └─ HalamanMenu (Stateless)
      └─ Scaffold
         ├─ AppBar
         └─ SingleChildScrollView
            └─ Column
               ├─ KepalaUsaha (Stateless)
               ├─ KartuKontak (Stateless)  → Card → ListTile x3
               └─ KartuMenu x5 (Stateless) → Card → Row
                  ├─ Text nama, Text harga, Chip kategori
                  └─ TombolFavorit (STATEFUL) → IconButton → Icon
```

## (d) Penjelasan Arsitektur

Widget tree adalah susunan widget yang saya tulis di dalam build(), yaitu konfigurasi ringan dan immutable tentang apa yang ingin ditampilkan. Element tree adalah pasangan yang bertahan lama untuk setiap widget pada posisinya; di sinilah objek State disimpan dan BuildContext berada. Render tree berisi RenderObject yang menghitung ukuran dan posisi (layout) lalu menggambar ke layar (paint). Ketika setState() dipanggil, element ditandai kotor, build() dipanggil ulang, widget baru dibandingkan dengan yang lama berdasarkan tipe dan key, lalu element dan render object lama dipakai ulang sehingga hanya properti yang berubah diperbarui.

Sesuai aturan praktis modul, saya memulai dari StatelessWidget dan hanya menjadikan Stateful bagian yang datanya berubah. UmkmApp, HalamanMenu, KepalaUsaha, KartuKontak, dan KartuMenu bersifat Stateless karena tampilannya hanya bergantung pada parameter atau data tetap. TombolFavorit satu-satunya Stateful karena status favorit (_favorit) berubah akibat interaksi pengguna dan harus bertahan di objek State. Dengan memisahkannya, menekan hati hanya membangun ulang ikon tersebut, bukan seluruh halaman atau kartu menu lain.

## (e) Pernyataan Penggunaan AI

Sebagian kerangka kode, widget test, dan draf README ini dibuat dengan bantuan Claude. Saya telah membaca, menjalankan, menguji, dan memahami kode, serta bertanggung jawab atas isi pengumpulan ini.

## Menjalankan

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

