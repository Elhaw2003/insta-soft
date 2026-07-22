class SupplierItemMovementArgs {
  const SupplierItemMovementArgs({
    required this.supplierCode,
    this.supplierName,
    this.itemCode,
    this.itemName,
  });

  final String supplierCode;
  final String? supplierName;
  final String? itemCode;
  final String? itemName;

  bool get isSingleItem => itemCode != null && itemCode!.trim().isNotEmpty;
}
