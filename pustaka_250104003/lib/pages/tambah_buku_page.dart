import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../core/validators.dart';
import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/konten_terpusat.dart';

class TambahBukuPage extends StatefulWidget {
  const TambahBukuPage({super.key});

  @override
  State<TambahBukuPage> createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _tahunController = TextEditingController();
  
  String? _kategoriTerpilih;
  bool _tersedia = true;

  void _resetForm() {
    _formKey.currentState?.reset();
    _judulController.clear();
    _penulisController.clear();
    _tahunController.clear();
    setState(() {
      _kategoriTerpilih = null;
      _tersedia = true;
    });
  }

  void _simpanBuku() {
    if (_formKey.currentState!.validate()) {
      final bukuBaru = Buku(
        id: BukuService.idBaru,
        judul: _judulController.text,
        penulis: _penulisController.text,
        tahun: int.parse(_tahunController.text),
        kategori: _kategoriTerpilih!,
        tersedia: _tersedia,
      );

      BukuService.tambah(bukuBaru);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Buku ${bukuBaru.judul} berhasil ditambahkan')),
      );

      _resetForm();
      
      // Pindah ke halaman daftar buku setelah simpan
      context.go('/buku'); 
    }
  }

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _tahunController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KontenTerpusat(
        lebarMaks: 480,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _judulController,
                  decoration: const InputDecoration(
                    labelText: 'Judul Buku',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Judul wajib diisi';
                    }
                    if (value.trim().length < 3) {
                      return 'Judul minimal 3 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _penulisController,
                  decoration: const InputDecoration(
                    labelText: 'Penulis',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => Validators.wajib(value, 'Penulis'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _tahunController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Tahun Terbit',
                    border: OutlineInputBorder(),
                  ),
                  validator: Validators.tahun,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _kategoriTerpilih,
                  decoration: const InputDecoration(
                    labelText: 'Kategori',
                    border: OutlineInputBorder(),
                  ),
                  items: ['Novel', 'Pengembangan Diri', 'Teknologi']
                      .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _kategoriTerpilih = value;
                    });
                  },
                  validator: (value) => value == null ? 'Kategori wajib dipilih' : null,
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Buku tersedia'),
                  value: _tersedia,
                  onChanged: (value) {
                    setState(() {
                      _tersedia = value;
                    });
                  },
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _simpanBuku,
                  child: const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Text('Simpan'),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: _resetForm,
                  child: const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Text('Reset'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}