enum InventoryReportType { detailed, summary }

enum InventoryUnit {
  large('large'),
  small('small');

  const InventoryUnit(this.apiValue);

  final String apiValue;
}
