import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_detailed_row.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_mode.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_summary_row.dart';

class SupplierLifecycleResponseModel {
  const SupplierLifecycleResponseModel({
    required this.mode,
    required this.summaryRows,
    required this.detailedRows,
    required this.meta,
  });

  final SupplierLifecycleMode mode;
  final List<SupplierLifecycleSummaryRow> summaryRows;
  final List<SupplierLifecycleDetailedRow> detailedRows;
  final SupplierBalancesMetaModel meta;

  factory SupplierLifecycleResponseModel.fromJson({
    required SupplierLifecycleMode mode,
    required Map<String, dynamic> json,
  }) {
    final data = Map<String, dynamic>.from(json['data'] as Map? ?? {});
    final rows = (data['rows'] as List<dynamic>? ?? const []);
    final metaMap = Map<String, dynamic>.from(json['meta'] as Map? ?? {});
    final currentPage = intFromJson(metaMap['current_page']);
    final perPage = intFromJson(metaMap['per_page']);
    final total = intFromJson(metaMap['total']);
    var lastPage = intFromJson(metaMap['last_page']);
    if (lastPage <= 0) {
      lastPage = perPage <= 0 ? 1 : ((total + perPage - 1) ~/ perPage);
      if (lastPage < 1) lastPage = 1;
    }

    final summaryRows = <SupplierLifecycleSummaryRow>[];
    final detailedRows = <SupplierLifecycleDetailedRow>[];

    for (final row in rows) {
      final map = Map<String, dynamic>.from(row as Map);
      if (mode == SupplierLifecycleMode.summary) {
        summaryRows.add(SupplierLifecycleSummaryRow.fromJson(map));
      } else {
        detailedRows.add(SupplierLifecycleDetailedRow.fromJson(map));
      }
    }

    return SupplierLifecycleResponseModel(
      mode: mode,
      summaryRows: summaryRows,
      detailedRows: detailedRows,
      meta: SupplierBalancesMetaModel(
        currentPage: currentPage,
        lastPage: lastPage,
        perPage: perPage,
        total: total,
      ),
    );
  }
}
