enum CustomerLifecycleMode {
  summary,
  detailed,
}

extension CustomerLifecycleModeX on CustomerLifecycleMode {
  String get apiValue => switch (this) {
    CustomerLifecycleMode.summary => 'summary',
    CustomerLifecycleMode.detailed => 'detailed',
  };
}
