import 'package:insta_soft_app/features/suppliers/data/models/supplier_account_movement_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';

class SupplierAccountMovementResponseModel {
  const SupplierAccountMovementResponseModel({
    required this.data,
    required this.openingBalance,
    required this.meta,
  });

  final List<SupplierAccountMovementModel> data;
  final num openingBalance;
  final SupplierBalancesMetaModel meta;

  factory SupplierAccountMovementResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    final metaMap = Map<String, dynamic>.from(json['meta'] as Map? ?? {});
    final currentPage = _asInt(metaMap['current_page']);
    final perPage = _asInt(metaMap['per_page']);
    final total = _asInt(metaMap['total']);
    var lastPage = _asInt(metaMap['last_page']);
    if (lastPage <= 0) {
      lastPage = perPage <= 0 ? 1 : ((total + perPage - 1) ~/ perPage);
      if (lastPage < 1) lastPage = 1;
    }

    return SupplierAccountMovementResponseModel(
      data: (json['data'] as List<dynamic>? ?? const [])
          .map(
            (e) => SupplierAccountMovementModel.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
      openingBalance: _asNum(json['opening_balance']),
      meta: SupplierBalancesMetaModel(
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

num _asNum(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
