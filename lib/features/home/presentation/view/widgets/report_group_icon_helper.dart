import 'package:flutter/material.dart';
import 'package:insta_soft_app/features/home/data/models/reports_catalog_model.dart';

class ReportGroupIconHelper {
  ReportGroupIconHelper._();

  static IconData iconForGroup(String key) {
    switch (key) {
      case 'customers':
        return Icons.people_outline_rounded;
      case 'suppliers':
        return Icons.local_shipping_outlined;
      case 'stores':
        return Icons.inventory_2_outlined;
      case 'sales':
        return Icons.point_of_sale_outlined;
      case 'purchases':
        return Icons.shopping_cart_outlined;
      case 'accounts':
        return Icons.account_balance_outlined;
      case 'installments':
        return Icons.payments_outlined;
      default:
        return Icons.assessment_outlined;
    }
  }

  static IconData iconForGroupModel(ReportGroupModel group) =>
      iconForGroup(group.key);
}
