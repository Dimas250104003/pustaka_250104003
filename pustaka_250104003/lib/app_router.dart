import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'pages/beranda_page.dart';
import 'pages/daftar_buku_page.dart';
import 'pages/tambah_buku_page.dart';
import 'pages/detail_buku_page.dart';
import 'widgets/main_layout.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const BerandaPage(),
        ),
        GoRoute(
          path: '/buku',
          builder: (context, state) => const DaftarBukuPage(),
        ),
        GoRoute(
          path: '/tambah',
          builder: (context, state) => const TambahBukuPage(),
        ),
        GoRoute(
          path: '/buku/:id',
          builder: (context, state) {
            final idStr = state.pathParameters['id'] ?? '';
            final id = int.tryParse(idStr) ?? 0;
            return DetailBukuPage(id: id);
          },
        ),
      ],
    ),
  ],
  // Halaman 404 jika URL tidak ditemukan
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('404 - Halaman Tidak Ditemukan')),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Halaman yang Anda cari tidak ada.', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.go('/'),
            child: const Text('Kembali ke Beranda'),
          ),
        ],
      ),
    ),
  ),
);