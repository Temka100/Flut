import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

// Файл, в котором build_runner сгенерирует код
part 'antivirus_database.g.dart';

/// Таблица антивирусов.
/// Drift сгенерирует класс AntivirusRow (одна запись таблицы),
/// чтобы не было конфликта с моделью приложения Antivirus.
@DataClassName('AntivirusRow')
class Antiviruses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get description => text()();

  /// Путь к изображению (assets/images/...)
  TextColumn get image => text()();

  /// Ключ иконки (см. models/antivirus_icons.dart)
  TextColumn get iconKey => text()();
}

/// Drift-база. Регистрируется в DI как lazySingleton.
@lazySingleton
@DriftDatabase(tables: [Antiviruses])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(
          driftDatabase(
            name: 'avpedia_drift',
            // Нужно только для запуска в браузере: файлы sqlite3.wasm и
            // drift_worker.js должны лежать в папке web/
            web: DriftWebOptions(
              sqlite3Wasm: Uri.parse('sqlite3.wasm'),
              driftWorker: Uri.parse('drift_worker.js'),
            ),
          ),
        );

  @override
  int get schemaVersion => 1;

  /// Стратегия миграций и первичное заполнение
  @override
  MigrationStrategy get migration => MigrationStrategy(
        // Вызывается один раз при первом создании базы
        onCreate: (m) async {
          await m.createAll();
          await _seedInitialData();
        },
        // Вызывается при увеличении schemaVersion
        onUpgrade: (m, from, to) async {
          // Пример для будущих версий схемы:
          // if (from == 1) {
          //   await m.addColumn(antiviruses, antiviruses.newColumn);
          // }
        },
      );

  /// Первоначальное заполнение (то, что раньше лежало в списке List)
  Future<void> _seedInitialData() async {
    await batch((batch) {
      batch.insertAll(antiviruses, [
        AntivirusesCompanion.insert(
          name: 'Kaspersky',
          description: 'Защита от вредоносных программ',
          image: 'assets/images/cybersecurity-icons_1.jpg',
          iconKey: 'security',
        ),
        AntivirusesCompanion.insert(
          name: 'Dr.Web',
          description: 'Антивирусная защита устройства',
          image: 'assets/images/cybersecurity-icons_2.jpg',
          iconKey: 'bug_report',
        ),
        AntivirusesCompanion.insert(
          name: '360 Total Security',
          description: 'Очистка и оптимизация системы',
          image: 'assets/images/cybersecurity-icons_3.jpg',
          iconKey: 'cleaning_services',
        ),
        AntivirusesCompanion.insert(
          name: 'Microsoft Defender',
          description: 'Защита Windows от угроз',
          image: 'assets/images/cybersecurity-icons_4.jpg',
          iconKey: 'computer',
        ),
        AntivirusesCompanion.insert(
          name: 'Comodo Cloud Antivirus',
          description: 'Облачный антивирус с песочницей',
          image: 'assets/images/cybersecurity-icons_5.jpg',
          iconKey: 'filter_drama',
        ),
      ]);
    });
  }
}
