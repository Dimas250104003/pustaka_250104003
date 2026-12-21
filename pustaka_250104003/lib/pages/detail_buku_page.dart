import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/konten_terpusat.dart';

class DetailBukuPage extends StatelessWidget {
  final int id;

  const DetailBukuPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final Buku? buku = BukuService.cariById(id);

    return KontenTerpusat(
      lebarMaks: 800,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: buku == null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Buku tidak ditemukan', style: TextStyle(fontSize: 18)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.go('/buku'),
                      child: const Text('Kembali ke daftar'),
                    ),
                  ],
                ),
              )
            : Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        buku.judul,
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      Text('Penulis: ${buku.penulis}', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 8),
                      Text('Tahun Terbit: ${buku.tahun}', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 8),
                      Text('Kategori: ${buku.kategori}', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 16),
                      Chip(
                        label: Text(buku.status),
                        backgroundColor: buku.tersedia ? Colors.green : Colors.orange,
                        labelStyle: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () => context.go('/buku'),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Kembali ke daftar'),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}