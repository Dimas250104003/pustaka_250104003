import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/buku_card.dart';
import '../widgets/konten_terpusat.dart';

class DaftarBukuPage extends StatefulWidget {
  const DaftarBukuPage({super.key});

  @override
  State<DaftarBukuPage> createState() => _DaftarBukuPageState();
}

class _DaftarBukuPageState extends State<DaftarBukuPage> {
  late Future<List<Buku>> _futureBuku;

  @override
  void initState() {
    super.initState();
    _futureBuku = BukuService.muatBuku();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KontenTerpusat(
        child: FutureBuilder<List<Buku>>(
          future: _futureBuku,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
            }

            final daftarBuku = snapshot.data ?? [];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Menampilkan ${daftarBuku.length} buku',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // Tampilan Mobile (List)
                      if (constraints.maxWidth < 600) {
                        return ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: daftarBuku.length,
                          itemBuilder: (context, index) {
                            final buku = daftarBuku[index];
                            return BukuCard(
                              buku: buku,
                              onTap: () => context.push('/buku/${buku.id}'), // Navigasi ke detail
                            );
                          },
                        );
                      } else {
                        // Tampilan Desktop (Grid)
                        return GridView.builder(
                          padding: const EdgeInsets.all(16),
                          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 400,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 2.2, 
                          ),
                          itemCount: daftarBuku.length,
                          itemBuilder: (context, index) {
                            final buku = daftarBuku[index];
                            return BukuCard(
                              buku: buku,
                              onTap: () => context.push('/buku/${buku.id}'), // Navigasi ke detail
                            );
                          },
                        );
                      }
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}