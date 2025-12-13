import 'package:intl/intl.dart';

class DateHelper {
  // Nama hari dalam Bahasa Indonesia
  static const List<String> _hariIndonesia = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];

  // Nama bulan dalam Bahasa Indonesia
  static const List<String> _bulanIndonesia = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  /// Format: Sabtu, 14 Desember 2025
  static String formatLengkap(DateTime date) {
    final hari = _hariIndonesia[date.weekday - 1];
    final tanggal = date.day;
    final bulan = _bulanIndonesia[date.month - 1];
    final tahun = date.year;

    return '$hari, $tanggal $bulan $tahun';
  }

  /// Format: 14 Desember 2025
  static String formatTanpaNamaHari(DateTime date) {
    final tanggal = date.day;
    final bulan = _bulanIndonesia[date.month - 1];
    final tahun = date.year;

    return '$tanggal $bulan $tahun';
  }

  /// Format: 14 Des 2025 (bulan singkat)
  static String formatSingkat(DateTime date) {
    final tanggal = date.day;
    final bulan = _bulanIndonesia[date.month - 1].substring(0, 3);
    final tahun = date.year;

    return '$tanggal $bulan $tahun';
  }

  /// Format: 14/12/2025
  static String formatAngka(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  /// Format: Sabtu, 14 Des
  static String formatHariTanggal(DateTime date) {
    final hari = _hariIndonesia[date.weekday - 1];
    final tanggal = date.day;
    final bulan = _bulanIndonesia[date.month - 1].substring(0, 3);

    return '$hari, $tanggal $bulan';
  }

  /// Cek apakah hari ini
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  /// Cek apakah kemarin
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day;
  }

  /// Format relative: "Hari ini", "Kemarin", atau tanggal lengkap
  static String formatRelative(DateTime date) {
    if (isToday(date)) return 'Hari ini';
    if (isYesterday(date)) return 'Kemarin';
    return formatLengkap(date);
  }
}