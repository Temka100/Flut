import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'antivirus_database.g.dart';

@DataClassName('AntivirusRow')
class Antiviruses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get description => text()();

  TextColumn get image => text()();

  TextColumn get iconKey => text()();
}

@lazySingleton
@DriftDatabase(tables: [Antiviruses])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(
          driftDatabase(
            name: 'avpedia_drift',
            web: DriftWebOptions(
              sqlite3Wasm: Uri.parse('sqlite3.wasm'),
              driftWorker: Uri.parse('drift_worker.js'),
            ),
          ),
        );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedInitialData();
        },
        onUpgrade: (m, from, to) async {
        },
      );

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
