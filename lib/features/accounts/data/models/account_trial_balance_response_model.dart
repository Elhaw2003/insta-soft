import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_model.dart';

class AccountTrialBalanceResponseModel {
  const AccountTrialBalanceResponseModel({
    required this.data,
    required this.meta,
    this.totals,
  });

  final List<AccountTrialBalanceModel> data;
  final AccountTrialBalanceMetaModel meta;
  final AccountTrialBalanceTotalsModel? totals;

  factory AccountTrialBalanceResponseModel.fromJson(Map<String, dynamic> json) {
    final metaMap = Map<String, dynamic>.from(json['meta'] as Map? ?? {});
    final currentPage = _asInt(metaMap['current_page']);
    final perPage = _asInt(metaMap['per_page']);
    final total = _asInt(metaMap['total']);
    var lastPage = _asInt(metaMap['last_page']);
    if (lastPage <= 0) {
      lastPage = perPage <= 0 ? 1 : ((total + perPage - 1) ~/ perPage);
      if (lastPage < 1) lastPage = 1;
    }

    final totalsMap = json['totals'];

    return AccountTrialBalanceResponseModel(
      data: (json['data'] as List<dynamic>? ?? const [])
          .map(
            (e) => AccountTrialBalanceModel.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
      meta: AccountTrialBalanceMetaModel(
        currentPage: currentPage,
        lastPage: lastPage,
        perPage: perPage,
        total: total,
      ),
      totals: totalsMap is Map
          ? AccountTrialBalanceTotalsModel.fromJson(
              Map<String, dynamic>.from(totalsMap),
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'data': data.map((e) => e.toJson()).toList(),
    'meta': meta.toJson(),
    if (totals != null) 'totals': totals!.toJson(),
  };
}

class AccountTrialBalanceMetaModel {
  const AccountTrialBalanceMetaModel({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  Map<String, dynamic> toJson() => {
    'current_page': currentPage,
    'last_page': lastPage,
    'per_page': perPage,
    'total': total,
  };
}

class AccountTrialBalanceTotalsModel {
  const AccountTrialBalanceTotalsModel({
    required this.debit,
    required this.credit,
    required this.difference,
  });

  final num debit;
  final num credit;
  final num difference;

  factory AccountTrialBalanceTotalsModel.fromJson(Map<String, dynamic> json) {
    return AccountTrialBalanceTotalsModel(
      debit: _asNum(json['debit']),
      credit: _asNum(json['credit']),
      difference: _asNum(json['difference']),
    );
  }

  Map<String, dynamic> toJson() => {
    'debit': debit,
    'credit': credit,
    'difference': difference,
  };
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
