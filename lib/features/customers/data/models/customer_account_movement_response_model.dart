import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_account_movement_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';

class CustomerAccountMovementResponseModel {
  const CustomerAccountMovementResponseModel({
    required this.data,
    required this.openingBalance,
    required this.meta,
  });

  final List<CustomerAccountMovementModel> data;
  final num openingBalance;
  final CustomerBalancesMetaModel meta;

  factory CustomerAccountMovementResponseModel.fromJson(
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

    return CustomerAccountMovementResponseModel(
      data: (json['data'] as List<dynamic>? ?? const [])
          .map(
            (e) => CustomerAccountMovementModel.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
      openingBalance: numFromJson(json['opening_balance']),
      meta: CustomerBalancesMetaModel(
        currentPage: currentPage,
        lastPage: lastPage,
        perPage: perPage,
        total: total,
      ),
    );
  }
}
