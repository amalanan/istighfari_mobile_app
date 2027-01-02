import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'phrases.dart';

export 'phrases.dart';

class Entry {
  Entry({required this.id, required this.count, required this.date, required this.createdAt, this.phraseId});
  final String id, date;
  final int count;
  final String? phraseId;
  final DateTime createdAt;
}

class IstighfarStore extends ChangeNotifier {
  IstighfarStore._() {
    _reload();
  }
  static final instance = IstighfarStore._();
  static const maxCount = 1000000;

  late final Future<Database> _db = _open();
  List<Entry> entries = [];

  static String key(DateTime d) => d.toIso8601String().substring(0, 10);

  Future<Database> _open() async => openDatabase(
    join(await getDatabasesPath(), 'istighfari.db'),
    version: 1,
    onCreate: (db, _) => db.execute(
        'CREATE TABLE entries(id TEXT PRIMARY KEY, count INTEGER NOT NULL CHECK(count > 0), '
            'phrase_id TEXT, date TEXT NOT NULL, created_at INTEGER NOT NULL)'),
  );

  Future<void> _reload() async {
    final rows = await (await _db).query('entries', orderBy: 'date DESC, created_at DESC');
    entries = [
      for (final r in rows)
        Entry(
          id: r['id'] as String,
          count: r['count'] as int,
          phraseId: r['phrase_id'] as String?,
          date: r['date'] as String,
          createdAt: DateTime.fromMillisecondsSinceEpoch(r['created_at'] as int),
        ),
    ];
    notifyListeners();
  }

  /// Saving the same id again replaces the row, so nothing is counted twice.
  Future<void> save({required String id, required int count, required DateTime date, String? phraseId, DateTime? createdAt}) async {
    await (await _db).insert(
      'entries',
      {
        'id': id,
        'count': count,
        'phrase_id': phraseId,
        'date': key(date),
        'created_at': (createdAt ?? DateTime.now()).millisecondsSinceEpoch,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    await _reload();
  }

  Future<void> delete(String id) async {
    await (await _db).delete('entries', where: 'id = ?', whereArgs: [id]);
    await _reload();
  }

  /// Rebuilds listeners after a goal changes.
  void refresh() => notifyListeners();

  Future<List<Map<String, Object?>>> exportRows() async => (await _db).query('entries');

  /// All or nothing. Same id replaces the row, so importing twice adds nothing.
  Future<void> importRows(List rows) async {
    await (await _db).transaction((txn) async {
      for (final r in rows) {
        final row = Map<String, Object?>.from(r as Map);
        final count = row['count'];
        if (count is! int || count < 1 || count > maxCount || row['id'] is! String) {
          throw const FormatException();
        }
        DateTime.parse(row['date'] as String);
        row['created_at'] as int;
        await txn.insert('entries', row, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    });
    await _reload();
  }

  Future<void> deleteAll() async {
    await (await _db).delete('entries');
    await _reload();
  }

  List<Entry> ofDay(String day) => entries.where((e) => e.date == day).toList();
  static int sum(Iterable<Entry> list) => list.fold(0, (s, e) => s + e.count);
}
