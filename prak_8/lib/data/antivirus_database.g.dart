// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'antivirus_database.dart';

// ignore_for_file: type=lint
class $AntivirusesTable extends Antiviruses
    with TableInfo<$AntivirusesTable, AntivirusRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AntivirusesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
    'image',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, description, image, iconKey];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'antiviruses';
  @override
  VerificationContext validateIntegrity(
    Insertable<AntivirusRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    } else if (isInserting) {
      context.missing(_imageMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_iconKeyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AntivirusRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AntivirusRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
    );
  }

  @override
  $AntivirusesTable createAlias(String alias) {
    return $AntivirusesTable(attachedDatabase, alias);
  }
}

class AntivirusRow extends DataClass implements Insertable<AntivirusRow> {
  final int id;
  final String name;
  final String description;

  /// Путь к изображению (assets/images/...)
  final String image;

  /// Ключ иконки (см. models/antivirus_icons.dart)
  final String iconKey;
  const AntivirusRow({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.iconKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['image'] = Variable<String>(image);
    map['icon_key'] = Variable<String>(iconKey);
    return map;
  }

  AntivirusesCompanion toCompanion(bool nullToAbsent) {
    return AntivirusesCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      image: Value(image),
      iconKey: Value(iconKey),
    );
  }

  factory AntivirusRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AntivirusRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      image: serializer.fromJson<String>(json['image']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'image': serializer.toJson<String>(image),
      'iconKey': serializer.toJson<String>(iconKey),
    };
  }

  AntivirusRow copyWith({
    int? id,
    String? name,
    String? description,
    String? image,
    String? iconKey,
  }) => AntivirusRow(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    image: image ?? this.image,
    iconKey: iconKey ?? this.iconKey,
  );
  AntivirusRow copyWithCompanion(AntivirusesCompanion data) {
    return AntivirusRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      image: data.image.present ? data.image.value : this.image,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AntivirusRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('image: $image, ')
          ..write('iconKey: $iconKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description, image, iconKey);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AntivirusRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.image == this.image &&
          other.iconKey == this.iconKey);
}

class AntivirusesCompanion extends UpdateCompanion<AntivirusRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> image;
  final Value<String> iconKey;
  const AntivirusesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.image = const Value.absent(),
    this.iconKey = const Value.absent(),
  });
  AntivirusesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String description,
    required String image,
    required String iconKey,
  }) : name = Value(name),
       description = Value(description),
       image = Value(image),
       iconKey = Value(iconKey);
  static Insertable<AntivirusRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? image,
    Expression<String>? iconKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (image != null) 'image': image,
      if (iconKey != null) 'icon_key': iconKey,
    });
  }

  AntivirusesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? description,
    Value<String>? image,
    Value<String>? iconKey,
  }) {
    return AntivirusesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      image: image ?? this.image,
      iconKey: iconKey ?? this.iconKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AntivirusesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('image: $image, ')
          ..write('iconKey: $iconKey')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AntivirusesTable antiviruses = $AntivirusesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [antiviruses];
}

typedef $$AntivirusesTableCreateCompanionBuilder =
    AntivirusesCompanion Function({
      Value<int> id,
      required String name,
      required String description,
      required String image,
      required String iconKey,
    });
typedef $$AntivirusesTableUpdateCompanionBuilder =
    AntivirusesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> description,
      Value<String> image,
      Value<String> iconKey,
    });

class $$AntivirusesTableFilterComposer
    extends Composer<_$AppDatabase, $AntivirusesTable> {
  $$AntivirusesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AntivirusesTableOrderingComposer
    extends Composer<_$AppDatabase, $AntivirusesTable> {
  $$AntivirusesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AntivirusesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AntivirusesTable> {
  $$AntivirusesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);
}

class $$AntivirusesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AntivirusesTable,
          AntivirusRow,
          $$AntivirusesTableFilterComposer,
          $$AntivirusesTableOrderingComposer,
          $$AntivirusesTableAnnotationComposer,
          $$AntivirusesTableCreateCompanionBuilder,
          $$AntivirusesTableUpdateCompanionBuilder,
          (
            AntivirusRow,
            BaseReferences<_$AppDatabase, $AntivirusesTable, AntivirusRow>,
          ),
          AntivirusRow,
          PrefetchHooks Function()
        > {
  $$AntivirusesTableTableManager(_$AppDatabase db, $AntivirusesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AntivirusesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AntivirusesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AntivirusesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> image = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
              }) => AntivirusesCompanion(
                id: id,
                name: name,
                description: description,
                image: image,
                iconKey: iconKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String description,
                required String image,
                required String iconKey,
              }) => AntivirusesCompanion.insert(
                id: id,
                name: name,
                description: description,
                image: image,
                iconKey: iconKey,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AntivirusesTable, AntivirusRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AntivirusesTable,
                    AntivirusRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AntivirusesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AntivirusesTable,
      AntivirusRow,
      $$AntivirusesTableFilterComposer,
      $$AntivirusesTableOrderingComposer,
      $$AntivirusesTableAnnotationComposer,
      $$AntivirusesTableCreateCompanionBuilder,
      $$AntivirusesTableUpdateCompanionBuilder,
      (
        AntivirusRow,
        BaseReferences<_$AppDatabase, $AntivirusesTable, AntivirusRow>,
      ),
      AntivirusRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AntivirusesTableTableManager get antiviruses =>
      $$AntivirusesTableTableManager(_db, _db.antiviruses);
}
