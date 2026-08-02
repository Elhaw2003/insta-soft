class CustomerDetailsArgs {
  const CustomerDetailsArgs({
    required this.customerCode,
    this.phone,
  });

  final String customerCode;
  final String? phone;
}
