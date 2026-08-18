// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_balance_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreBalanceItemModel _$StoreBalanceItemModelFromJson(
  Map<String, dynamic> json,
) => StoreBalanceItemModel(
  itemCode: stringFromJson(json['item_code']),
  name: stringFromJson(json['name']),
  unit: stringFromJson(json['unit']),
  buyPrice: numFromJson(json['buy_price']),
  balance: numFromJson(json['balance']),
  cost: numFromJson(json['cost']),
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
