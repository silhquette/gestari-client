class AccountHelper {
  /// == Account Number Formatting Helpers ==
  /// Formats an account number by following specific patterns.
  static String formatAccountNumber(int number) {
    return number.toString().padLeft(3, '0');
  }

  static String formatFullAccountNumber(int number) {
    final formattedNumber = formatAccountNumber(number);
    return 'Rek. BSG/2004/04/01/$formattedNumber';
  }
}