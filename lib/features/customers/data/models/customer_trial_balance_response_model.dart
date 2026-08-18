import 'package:insta_soft_app/core/helpers/json_helpers.dart';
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
    final currentPage = intFromJson(metaMap['current_page']);
    final perPage = intFromJson(metaMap['per_page']);
    final total = intFromJson(metaMap['total']);
    var lastPage = intFromJson(metaMap['last_page']);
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
