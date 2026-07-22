// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:insta_soft_app/core/theme/app_text_styles.dart';
// import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
// import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
// import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
// import 'package:insta_soft_app/core/utilities/app_colors.dart';
// import 'package:insta_soft_app/core/utilities/app_strings.dart';
// import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';
// import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';

// class CustomerMonthlyChartWidget extends StatelessWidget {
//   const CustomerMonthlyChartWidget({super.key, required this.monthly});

//   final List<CustomerMonthlyStatsModel> monthly;

//   @override
//   Widget build(BuildContext context) {
//     final sorted = [...monthly]..sort((a, b) => a.month.compareTo(b.month));
//     final byMonth = {
//       for (final item in sorted) item.month: item,
//     };

//     final points = List.generate(12, (index) {
//       final month = index + 1;
//       return byMonth[month] ??
//           CustomerMonthlyStatsModel(month: month, sales: 0, profit: 0);
//     });

//     final maxY = points
//         .expand((e) => [e.sales.toDouble(), e.profit.toDouble()])
//         .fold<double>(0, (max, value) => value > max ? value : max);
//     final chartMaxY = maxY <= 0 ? 10.0 : maxY * 1.2;

//     return Material(
//       color: AppColors.white,
//       elevation: 1,
//       shadowColor: AppColors.black.withValues(alpha: 0.08),
//       borderRadius: BorderRadius.circular(AppRadius.lg),
//       child: Padding(
//         padding: EdgeInsets.all(AppSpacing.lg),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               AppStrings.monthlyChart,
//               style: AppTextStyles.subtitle.copyWith(
//                 color: AppColors.primaryDark,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//             SizedBox(height: AppSpacing.md),
//             Row(
//               children: [
//                 _LegendDot(color: AppColors.primary, label: AppStrings.sales),
//                 SizedBox(width: AppSpacing.lg),
//                 _LegendDot(color: AppColors.success, label: AppStrings.profit),
//               ],
//             ),
//             SizedBox(height: AppSpacing.xl),
//             SizedBox(
//               height: AppSpacing.massive * 3,
//               child: LineChart(
//                 LineChartData(
//                   minX: 1,
//                   maxX: 12,
//                   minY: 0,
//                   maxY: chartMaxY,
//                   gridData: FlGridData(
//                     show: true,
//                     drawVerticalLine: false,
//                     getDrawingHorizontalLine: (_) => FlLine(
//                       color: AppColors.greyLight.withValues(alpha: 0.7),
//                       strokeWidth: 1,
//                     ),
//                   ),
//                   borderData: FlBorderData(show: false),
//                   titlesData: FlTitlesData(
//                     topTitles: const AxisTitles(
//                       sideTitles: SideTitles(showTitles: false),
//                     ),
//                     rightTitles: const AxisTitles(
//                       sideTitles: SideTitles(showTitles: false),
//                     ),
//                     leftTitles: AxisTitles(
//                       sideTitles: SideTitles(
//                         showTitles: true,
//                         reservedSize: AppSpacing.huge,
//                         getTitlesWidget: (value, meta) {
//                           return Text(
//                             value.toInt().toString(),
//                             style: AppTextStyles.subtitle.copyWith(
//                               color: AppColors.secondaryText,
//                               fontSize: AppFontSize.xs,
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                     bottomTitles: AxisTitles(
//                       sideTitles: SideTitles(
//                         showTitles: true,
//                         interval: 1,
//                         getTitlesWidget: (value, meta) {
//                           final month = value.toInt();
//                           if (month < 1 || month > 12) {
//                             return const SizedBox.shrink();
//                           }
//                           return Padding(
//                             padding: EdgeInsets.only(top: AppSpacing.xs),
//                             child: Text(
//                               month.toString(),
//                               style: AppTextStyles.subtitle.copyWith(
//                                 color: AppColors.secondaryText,
//                                 fontSize: AppFontSize.xs,
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                   lineTouchData: LineTouchData(
//                     touchTooltipData: LineTouchTooltipData(
//                       getTooltipItems: (touchedSpots) {
//                         return touchedSpots.map((spot) {
//                           final month = spot.x.toInt();
//                           final label = spot.barIndex == 0
//                               ? AppStrings.sales
//                               : AppStrings.profit;
//                           return LineTooltipItem(
//                             '${CustomerPeriodHelper.monthLabel(month)}\n$label: ${spot.y.toStringAsFixed(2)}',
//                             AppTextStyles.subtitle.copyWith(
//                               color: AppColors.white,
//                               fontSize: AppFontSize.sm,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           );
//                         }).toList();
//                       },
//                     ),
//                   ),
//                   lineBarsData: [
//                     LineChartBarData(
//                       isCurved: true,
//                       color: AppColors.primary,
//                       barWidth: 3,
//                       dotData: const FlDotData(show: false),
//                       belowBarData: BarAreaData(
//                         show: true,
//                         color: AppColors.primary.withValues(alpha: 0.12),
//                       ),
//                       spots: [
//                         for (final point in points)
//                           FlSpot(point.month.toDouble(), point.sales.toDouble()),
//                       ],
//                     ),
//                     LineChartBarData(
//                       isCurved: true,
//                       color: AppColors.success,
//                       barWidth: 3,
//                       dotData: const FlDotData(show: false),
//                       spots: [
//                         for (final point in points)
//                           FlSpot(
//                             point.month.toDouble(),
//                             point.profit.toDouble(),
//                           ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 duration: const Duration(milliseconds: 650),
//                 curve: Curves.easeOutCubic,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _LegendDot extends StatelessWidget {
//   const _LegendDot({required this.color, required this.label});

//   final Color color;
//   final String label;

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: AppSpacing.md,
//           height: AppSpacing.md,
//           decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//         ),
//         SizedBox(width: AppSpacing.xs),
//         Text(
//           label,
//           style: AppTextStyles.subtitle.copyWith(
//             color: AppColors.secondaryText,
//             fontSize: AppFontSize.sm,
//           ),
//         ),
//       ],
//     );
//   }
// }
