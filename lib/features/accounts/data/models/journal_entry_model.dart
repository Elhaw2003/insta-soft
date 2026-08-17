class JournalEntryModel {
  const JournalEntryModel({
    required this.entryCode,
    required this.entryType,
    required this.entryDatetime,
    required this.lines,
  });

  final String entryCode;
  final String entryType;
  final String entryDatetime;
  final List<JournalEntryLineModel> lines;

  num get totalDebit =>
      lines.fold<num>(0, (sum, line) => sum + line.debit);

  num get totalCredit =>
      lines.fold<num>(0, (sum, line) => sum + line.credit);

  bool get isBalanced => (totalDebit - totalCredit).abs() < 0.01;

  factory JournalEntryModel.fromJson(Map<String, dynamic> json) {
    return JournalEntryModel(
      entryCode: _stringFromJson(json['entry_code']),
      entryType: _stringFromJson(json['entry_type']),
      entryDatetime: _stringFromJson(json['entry_datetime']),
      lines: (json['lines'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map(
            (item) => JournalEntryLineModel.fromJson(
              Map<String, dynamic>.from(item),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'entry_code': entryCode,
    'entry_type': entryType,
    'entry_datetime': entryDatetime,
    'lines': lines.map((e) => e.toJson()).toList(),
  };
}

class JournalEntryLineModel {
  const JournalEntryLineModel({
    required this.accountCode,
    required this.accountName,
    required this.debit,
    required this.credit,
  });

  final String accountCode;
  final String accountName;
  final num debit;
  final num credit;

  bool get isDebitLine => debit > 0;

  factory JournalEntryLineModel.fromJson(Map<String, dynamic> json) {
    return JournalEntryLineModel(
      accountCode: _stringFromJson(json['account_code']),
      accountName: _stringFromJson(json['account_name']),
      debit: _numFromJson(json['debit']),
      credit: _numFromJson(json['credit']),
    );
  }

  Map<String, dynamic> toJson() => {
    'account_code': accountCode,
    'account_name': accountName,
    'debit': debit,
    'credit': credit,
  };
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
