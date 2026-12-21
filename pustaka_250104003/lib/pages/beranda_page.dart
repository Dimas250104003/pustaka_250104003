import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../data/buku_service.dart';
import '../widgets/kartu_statistik.dart';
import '../widgets/buku_card.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final koleksiTerbaru = BukuService.semua.take(3).toList();

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner dengan Stack
            Stack(
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 20,
                  child: Text(
                    'Selamat datang\ndi PustakaKu',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Positioned(
                  right: 20,
                  top: 50,
                  child: Icon(
                    Icons.menu_book,
                    size: 100,
                    color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Row Statistik
            Row(
              children: [
                Expanded(child: KartuStatistik(ikon: Icons.book, angka: '${BukuService.semua.length}', label: 'Total Buku')),
                const SizedBox(width: 8),
                Expanded(child: KartuStatistik(ikon: Icons.check_circle, angka: '${BukuService.jumlahTersedia}', label: 'Tersedia')),
                const SizedBox(width: 8),
                Expanded(child: KartuStatistik(ikon: Icons.bookmark, angka: '${BukuService.jumlahDipinjam}', label: 'Dipinjam')),
              ],
            ),
            const SizedBox(height: 24),

            // Koleksi Terbaru & Tombol Lihat Semua
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Koleksi Terbaru',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () => context.go('/buku'),
                  child: const Text('Lihat semua buku'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Daftar Buku (Bisa diklik)
            ...koleksiTerbaru.map((buku) => BukuCard(
                  buku: buku,
                  onTap: () => context.push('/buku/${buku.id}'),
                )),
          ],
        ),
      ),
    );
  }
}