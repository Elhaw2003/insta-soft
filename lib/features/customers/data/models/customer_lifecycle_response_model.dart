import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_detailed_row.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_mode.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_summary_row.dart';

class CustomerLifecycleResponseModel {
  const CustomerLifecycleResponseModel({
    required this.mode,
    required this.summaryRows,
    required this.detailedRows,
    required this.meta,
  });

  final CustomerLifecycleMode mode;
  final List<CustomerLifecycleSummaryRow> summaryRows;
  final List<CustomerLifecycleDetailedRow> detailedRows;
  final CustomerBalancesMetaModel meta;

  factory CustomerLifecycleResponseModel.fromJson({
    required CustomerLifecycleMode mode,
    required Map<String, dynamic> json,
  }) {
    final data = Map<String, dynamic>.from(json['data'] as Map? ?? {});
    final rows = (data['rows'] as List<dynamic>? ?? const []);
    final metaMap = Map<String, dynamic>.from(json['meta'] as Map? ?? {});
    final currentPage = _asInt(metaMap['current_page']);
    final perPage = _asInt(metaMap['per_page']);
    final total = _asInt(metaMap['total']);
    var lastPage = _asInt(metaMap['last_page']);
    if (lastPage <= 0) {
      lastPage = perPage <= 0 ? 1 : ((total + perPage - 1) ~/ perPage);
      if (lastPage < 1) lastPage = 1;
    }

    final summaryRows = <CustomerLifecycleSummaryRow>[];
    final detailedRows = <CustomerLifecycleDetailedRow>[];

    for (final row in rows) {
      final map = Map<String, dynamic>.from(row as Map);
      if (mode == CustomerLifecycleMode.summary) {
        summaryRows.add(CustomerLifecycleSummaryRow.fromJson(map));
      } else {
        detailedRows.add(CustomerLifecycleDetailedRow.fromJson(map));
      }
    }

    return CustomerLifecycleResponseModel(
      mode: mode,
      summaryRows: summaryRows,
      detailedRows: detailedRows,
      meta: CustomerBalancesMetaModel(
        currentPage: currentPage,
        lastPage: lastPage,
        perPage: perPage,
        total: total,
      ),
    );
  }
}

int _asInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
