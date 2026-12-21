import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PustakaKu'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          TextButton(
            onPressed: () => context.go('/'),
            child: const Text('Beranda', style: TextStyle(color: Colors.black87)),
          ),
          TextButton(
            onPressed: () => context.go('/buku'),
            child: const Text('Daftar Buku', style: TextStyle(color: Colors.black87)),
          ),
          TextButton(
            onPressed: () => context.go('/tambah'),
            child: const Text('Tambah Buku', style: TextStyle(color: Colors.black87)),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: child, // Ini akan diisi oleh halaman-halaman kita
    );
  }
}