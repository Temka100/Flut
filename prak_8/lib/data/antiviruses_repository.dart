import 'package:drift/drift.dart' show Value;
import 'package:injectable/injectable.dart';

import '../models/antivirus.dart';
import '../models/antivirus_icons.dart';
import 'antivirus_database.dart' as db;

/// Репозиторий: прослойка между BLoC и базой данных.
/// BLoC работает только с моделью Antivirus и не знает про Drift.
@lazySingleton
class AntivirusesRepository {
  final db.AppDatabase _db;

  AntivirusesRepository(this._db);

  /// Read: все пункты списка
  Future<List<Antivirus>> fetchAntiviruses() async {
    final List<db.AntivirusRow> rows =
        await _db.select(_db.antiviruses).get();

    return rows.map(_toModel).toList();
  }

  /// Read: один пункт по id
  Future<Antivirus?> getById(int id) async {
    final row = await (_db.select(_db.antiviruses)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();

    return row == null ? null : _toModel(row);
  }

  /// Create: добавить пункт, возвращает id новой записи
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

  /// Update: изменить пункт, true — если запись найдена и обновлена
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

  /// Delete: удалить пункт, возвращает количество удалённых записей
  Future<int> delete(int id) {
    return (_db.delete(_db.antiviruses)..where((t) => t.id.equals(id))).go();
  }

  /// Преобразование записи Drift (AntivirusRow) в модель приложения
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
