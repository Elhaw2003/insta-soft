// Shared JSON deserialization helpers used by all models.
// Handles null / unexpected types from the API by returning safe defaults.

String stringFromJson(dynamic value) {
  if (value == null) return 'لا يوجد';
  final text = value.toString().trim();
  return text.isEmpty ? 'لا يوجد' : text;
}

String nullableStringFromJson(dynamic value) => stringFromJson(value);

num numFromJson(dynamic value) {
  if (value == null) return 0;
  if (value is num) return value;
  return num.tryParse(value.toString()) ?? 0;
}

num? nullableNumFromJson(dynamic value) {
  if (value == null) return null;
  if (value is num) return value;
  return num.tryParse(value.toString());
}

int intFromJson(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString()) ?? 0;
}
