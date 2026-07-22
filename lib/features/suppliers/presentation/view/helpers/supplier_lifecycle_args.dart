class SupplierLifecycleArgs {
  const SupplierLifecycleArgs({
    required this.supplierCode,
    required this.itemCode,
    this.itemName,
  });

  final String supplierCode;
  final String itemCode;
  final String? itemName;
}
