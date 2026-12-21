class Validators {
  // Validasi wajib diisi
  static String? wajib(String? v, [String label = 'Kolom']) {
    if (v == null || v.trim().isEmpty) {
      return '$label wajib diisi';
    }
    return null;
  }

  // Validasi tahun terbit
  static String? tahun(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Tahun wajib diisi';
    }
    final int? parsed = int.tryParse(v);
    if (parsed == null) {
      return 'Tahun harus berupa angka';
    }
    final int tahunSekarang = DateTime.now().year;
    if (parsed < 1900 || parsed > tahunSekarang) {
      return 'Tahun harus antara 1900 dan $tahunSekarang';
    }
    return null;
  }
}