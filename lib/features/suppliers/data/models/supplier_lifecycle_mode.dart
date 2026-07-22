enum SupplierLifecycleMode {
  summary,
  detailed,
}

extension SupplierLifecycleModeX on SupplierLifecycleMode {
  String get apiValue => switch (this) {
    SupplierLifecycleMode.summary => 'summary',
    SupplierLifecycleMode.detailed => 'detailed',
  };
}
