import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_trial_balance_model.dart';

class CustomerTrialBalanceResponseModel {
  const CustomerTrialBalanceResponseModel({
    required this.data,
    required this.meta,
  });

  final List<CustomerTrialBalanceModel> data;
  final CustomerBalancesMetaModel meta;

  factory CustomerTrialBalanceResponseModel.fromJson(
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

    return CustomerTrialBalanceResponseModel(
      data: (json['data'] as List<dynamic>? ?? const [])
          .map(
            (e) => CustomerTrialBalanceModel.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
      meta: CustomerBalancesMetaModel(
        currentPage: currentPage,
        lastPage: lastPage,
        perPage: perPage,
        total: total,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'data': data.map((e) => e.toJson()).toList(),
    'meta': meta.toJson(),
  };
}

int _asInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
