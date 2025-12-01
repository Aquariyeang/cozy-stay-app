import 'package:intl/intl.dart';

class Formatter {
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(date);
  }

  static String toApiDate(String formattedDate) {
    // Parse the string first
    DateTime parsed = DateFormat('dd-MMM-yyyy').parse(formattedDate);
    // Format to yyyy-MM-dd
    return DateFormat('yyyy-MM-dd').format(parsed); // 2025-12-16
  }
}
