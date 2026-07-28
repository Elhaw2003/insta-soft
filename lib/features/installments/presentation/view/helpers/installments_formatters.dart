String formatInstallmentMoney(num value) {
  final fixed = value.toStringAsFixed(2);
  final parts = fixed.split('.');
  final integerPart = parts[0];
  final decimalPart = parts.length > 1 ? parts[1] : '00';
  final isNegative = integerPart.startsWith('-');
  final digits = isNegative ? integerPart.substring(1) : integerPart;
  final buffer = StringBuffer();
  if (isNegative) buffer.write('-');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return '${buffer.toString()}.$decimalPart ج.م';
}

String formatInstallmentApiDate(String date) {
  final parts = date.split('-');
  if (parts.length == 3) {
    return '${parts[2]}/${parts[1]}/${parts[0]}';
  }
  return date;
}

String formatInstallmentMonthYear(int month, int year) {
  const monthNames = <String>[
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  if (month < 1 || month > 12) {
    return '$month $year';
  }

  return '${monthNames[month - 1]} $year';
}
