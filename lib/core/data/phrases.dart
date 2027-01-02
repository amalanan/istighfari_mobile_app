import 'dart:convert';

import 'package:istighfari/core/storage/local_storage.dart';

class Phrase {
  Phrase(this.id, this.text, {this.archived = false});
  final String id;
  String text;
  bool archived;
}

abstract final class Phrases {
  static final List<Phrase> all = _load();

  static List<Phrase> _load() {
    final saved = LocalStorage.instance.getString('phrases') ?? '';
    if (saved.isEmpty) {
      return [
        Phrase('p1', 'أستغفر الله العظيم'),
        Phrase('p2', 'أستغفر الله وأتوب إليه'),
        Phrase('p3', 'سيد الاستغفار'),
      ];
    }
    return fromJson(jsonDecode(saved) as List);
  }

  static List<Phrase> fromJson(List list) => [
        for (final p in list)
          Phrase(p['id'] as String, p['text'] as String, archived: p['archived'] as bool),
      ];

  static List<Map<String, Object>> toJson() =>
      [for (final p in all) {'id': p.id, 'text': p.text, 'archived': p.archived}];

  static Future<void> save() => LocalStorage.instance.setString('phrases', jsonEncode(toJson()));

  static String? get defaultId {
    final id = LocalStorage.instance.getString('default_phrase');
    return all.any((p) => p.id == id && !p.archived) ? id : null;
  }
}

/// Includes archived phrases, so old entries keep their text.
Map<String, String> get phraseTexts => {for (final p in Phrases.all) p.id: p.text};
