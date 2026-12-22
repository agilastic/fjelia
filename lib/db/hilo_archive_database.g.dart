// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hilo_archive_database.dart';

// ignore_for_file: type=lint
abstract class _$HiloArchiveDatabase extends GeneratedDatabase {
  _$HiloArchiveDatabase(QueryExecutor e) : super(e);
  $HiloArchiveDatabaseManager get managers => $HiloArchiveDatabaseManager(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [];
}

class $HiloArchiveDatabaseManager {
  final _$HiloArchiveDatabase _db;
  $HiloArchiveDatabaseManager(this._db);
}
