extension DateFormatExtension on DateTime {
  String get toCustomFormat {
    const monthAbbr = [
      'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'
    ];

    final day = this.day.toString().padLeft(2, '0');
    final month = monthAbbr[this.month - 1];
    final year = this.year;

    return '$day-$month-$year';
  }
}
