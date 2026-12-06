import 'package:drift/drift.dart' show Value;
import 'package:injectable/injectable.dart';

import '../models/antivirus.dart';
import '../models/antivirus_icons.dart';
import 'antivirus_database.dart' as db;

@lazySingleton
class AntivirusesRepository {
  final db.AppDatabase _db;

  AntivirusesRepository(this._db);

  Future<List<Antivirus>> fetchAntiviruses() async {
    final List<db.AntivirusRow> rows =
        await _db.select(_db.antiviruses).get();

    return rows.map(_toModel).toList();
  }

  Future<Antivirus?> getById(int id) async {
    final row = await (_db.select(_db.antiviruses)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();

    return row == null ? null : _toModel(row);
  }

  Future<int> add(Antivirus antivirus) {
    return _db.into(_db.antiviruses).insert(
          db.AntivirusesCompanion.insert(
            name: antivirus.name,
            description: antivirus.description,
            image: antivirus.image,
            iconKey: keyFromIcon(antivirus.icon),
          ),
        );
  }

  Future<bool> update(Antivirus antivirus) async {
    final updated = await (_db.update(_db.antiviruses)
          ..where((t) => t.id.equals(antivirus.id)))
        .write(
      db.AntivirusesCompanion(
        name: Value(antivirus.name),
        description: Value(antivirus.description),
        image: Value(antivirus.image),
        iconKey: Value(keyFromIcon(antivirus.icon)),
      ),
    );

    return updated > 0;
  }

  Future<int> delete(int id) {
    return (_db.delete(_db.antiviruses)..where((t) => t.id.equals(id))).go();
  }

  Antivirus _toModel(db.AntivirusRow row) {
    return Antivirus(
      id: row.id,
      name: row.name,
      description: row.description,
      image: row.image,
      icon: iconFromKey(row.iconKey),
    );
  }
}
