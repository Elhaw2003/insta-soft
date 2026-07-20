class CustomerPeriodHelper {
  CustomerPeriodHelper._();

  static const int defaultPeriod = 4;
  static const int customPeriod = -1;

  static const Map<int, String> labels = {
    0: 'اليوم',
    1: 'أمس',
    2: 'الأسبوع الحالي',
    3: 'الأسبوع السابق',
    4: 'الشهر الحالي',
    5: 'الشهر السابق',
    6: 'آخر 3 شهور',
    7: 'آخر 6 شهور',
    8: 'السنة الحالية',
    9: 'السنة السابقة',
  };

  static List<int> get periods => labels.keys.toList();

  static String labelFor(int period) => labels[period] ?? period.toString();

  static String monthLabel(int month) {
    const months = [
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
    if (month < 1 || month > 12) return month.toString();
    return months[month - 1];
  }
}
