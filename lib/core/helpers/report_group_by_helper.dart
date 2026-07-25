import 'package:insta_soft_app/core/utilities/app_strings.dart';

class ReportGroupByHelper {
  ReportGroupByHelper._();

  static const String day = 'day';
  static const String week = 'week';
  static const String month = 'month';
  static const String year = 'year';
  static const String defaultGroupBy = day;

  static const List<String> values = [day, week, month, year];

  static String labelFor(String value) {
    return switch (value) {
      week => AppStrings.groupByWeek,
      month => AppStrings.groupByMonth,
      year => AppStrings.groupByYear,
      _ => AppStrings.groupByDay,
    };
  }
}
