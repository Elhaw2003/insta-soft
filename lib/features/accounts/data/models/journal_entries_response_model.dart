import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/accounts/data/models/journal_entry_model.dart';

class JournalEntriesResponseModel {
  const JournalEntriesResponseModel({
    required this.entries,
    required this.meta,
  });

  final List<JournalEntryModel> entries;
  final JournalEntriesMetaModel meta;

  factory JournalEntriesResponseModel.fromJson(Map<String, dynamic> json) {
    final metaMap = Map<String, dynamic>.from(json['meta'] as Map? ?? {});
    final currentPage = intFromJson(metaMap['current_page']);
    final perPage = intFromJson(metaMap['per_page']);
    final total = intFromJson(metaMap['total']);
    var lastPage = intFromJson(metaMap['last_page']);
    if (lastPage <= 0) {
      lastPage = perPage <= 0 ? 1 : ((total + perPage - 1) ~/ perPage);
      if (lastPage < 1) lastPage = 1;
    }

    return JournalEntriesResponseModel(
      entries: (json['entries'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map(
            (item) =>
                JournalEntryModel.fromJson(Map<String, dynamic>.from(item)),
          )
          .toList(),
      meta: JournalEntriesMetaModel(
        currentPage: currentPage,
        lastPage: lastPage,
        perPage: perPage,
        total: total,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'entries': entries.map((e) => e.toJson()).toList(),
    'meta': meta.toJson(),
  };
}

class JournalEntriesMetaModel {
  const JournalEntriesMetaModel({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  Map<String, dynamic> toJson() => {
    'current_page': currentPage,
    'last_page': lastPage,
    'per_page': perPage,
    'total': total,
  };
}
