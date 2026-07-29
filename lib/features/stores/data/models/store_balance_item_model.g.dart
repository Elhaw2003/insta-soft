// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_balance_item_model.dart';

StoreBalanceItemModel _$StoreBalanceItemModelFromJson(
  Map<String, dynamic> json,
) => StoreBalanceItemModel(
  itemCode: _stringFromJson(json['item_code']),
  name: _stringFromJson(json['name']),
  unit: _stringFromJson(json['unit']),
  buyPrice: _numFromJson(json['buy_price']),
  balance: _numFromJson(json['balance']),
  cost: _numFromJson(json['cost']),
);

Map<String, dynamic> _$StoreBalanceItemModelToJson(
  StoreBalanceItemModel instance,
) => <String, dynamic>{
  'item_code': instance.itemCode,
  'name': instance.name,
  'unit': instance.unit,
  'buy_price': instance.buyPrice,
  'balance': instance.balance,
  'cost': instance.cost,
};
