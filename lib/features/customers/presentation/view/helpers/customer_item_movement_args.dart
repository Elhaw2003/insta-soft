class CustomerItemMovementArgs {
  const CustomerItemMovementArgs({
    required this.customerCode,
    this.itemCode,
    this.itemName,
  });

  final String customerCode;
  final String? itemCode;
  final String? itemName;

  bool get isSingleItem =>
      itemCode != null && itemCode!.trim().isNotEmpty;
}
