/// Formatting and validation helpers for numeric measurements.
abstract final class Formatters {
  static String number(double value, {int decimals = 2}) {
    if (value == value.roundToDouble()) {
      return value.toStringAsFixed(0);
    }
    return value.toStringAsFixed(decimals);
  }

  static String shortDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  static String? positiveNumberValidator(String? raw, {String field = 'Value'}) {
    if (raw == null || raw.trim().isEmpty) {
      return '$field is required.';
    }
    final parsed = double.tryParse(raw.trim());
    if (parsed == null) {
      return 'Enter a valid number.';
    }
    if (parsed <= 0) {
      return '$field must be greater than zero.';
    }
    return null;
  }
}
