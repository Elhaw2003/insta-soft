class CustomerLifecycleArgs {
  const CustomerLifecycleArgs({
    required this.customerCode,
    required this.itemCode,
    this.itemName,
  });

  final String customerCode;
  final String itemCode;
  final String? itemName;
}
