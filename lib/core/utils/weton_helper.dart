class WetonHelper {
  // Pasaran Jawa (siklus 5 hari)
  static const List<String> _pasaran = [
    'Legi',
    'Pahing',
    'Pon',
    'Wage',
    'Kliwon',
  ];

  // Hari Jawa (sama dengan hari Masehi)
  static const List<String> _hariJawa = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];

  // Tanggal referensi: 13 Desember 2025 = Sabtu Wage
  static final DateTime _tanggalReferensi = DateTime(2025, 12, 13);
  static const int _indexPasaranReferensi = 3; // Wage (index ke-3)

  /// Get Weton lengkap: "Sabtu Wage"
  static String getWeton(DateTime date) {
    final hari = _hariJawa[date.weekday - 1];
    final pasaran = getPasaran(date);
    return '$hari $pasaran';
  }

  /// Get hanya Pasaran: "Wage"
  static String getPasaran(DateTime date) {
    // Hitung selisih hari dari tanggal referensi
    final selisihHari = date.difference(_tanggalReferensi).inDays;
    
    // Hitung index pasaran (mod 5 karena siklus 5 hari)
    final indexPasaran = (_indexPasaranReferensi + selisihHari) % 5;
    
    // Handle negative modulo
    final indexPositif = indexPasaran < 0 ? indexPasaran + 5 : indexPasaran;
    
    return _pasaran[indexPositif];
  }

  /// Get hanya Hari Jawa: "Sabtu"
  static String getHariJawa(DateTime date) {
    return _hariJawa[date.weekday - 1];
  }

  /// Get Weton dalam format object (untuk kebutuhan lebih kompleks)
  static WetonModel getWetonModel(DateTime date) {
    return WetonModel(
      hari: getHariJawa(date),
      pasaran: getPasaran(date),
      tanggal: date,
    );
  }
}

/// Model untuk Weton (optional, kalau mau lebih terstruktur)
class WetonModel {
  final String hari;
  final String pasaran;
  final DateTime tanggal;

  WetonModel({
    required this.hari,
    required this.pasaran,
    required this.tanggal,
  });

  String get wetonLengkap => '$hari $pasaran';

  @override
  String toString() => wetonLengkap;
}