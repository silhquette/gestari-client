import 'package:intl/intl.dart';

class NumericHelper {
  /// == Numeric Formatting Helpers ==
  /// Formats a double value to a string with specified decimal places.
  static String formatRupiah(num value) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 2,
    ).format(value);
  }

  /// == Numeric Parsing Helpers ==
  /// Parses a dynamic value to double. Returns 0.0 if parsing fails.
  static double parseDouble(dynamic value) {
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    } else if (value is double) {
      return value;
    } else if (value is int) {
      return value.toDouble();
    } else {
      return 0.0;
    }
  }

  static int parseInt(dynamic value) {
    if (value is String) {
      return int.tryParse(value) ?? 0;
    } else if (value is int) {
      return value;
    } else if (value is double) {
      return value.toInt();
    } else {
      return 0;
    }
  }
}